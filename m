From: "removed-user" <removed-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a recursive attribute set tree flattening function
Date: Sat, 13 Jun 2026 02:12:30 +0000
Message-ID: <237776.c4697121805@nixpkgs.nixlore.dev>
In-Reply-To: <237776@nixpkgs.nixlore.dev>
References: <237776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237776#issuecomment-4697121805
X-GitHub-Login: removed-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partly related?

Using this to map legacyPackages to flat packages?; certainly think it could be cleaner, but taking this as example gives me some idea's/suggestions for the final function here.

```nix
# flatten.nix
{ lib }:
let
  # Helper to find how many 'prev' links exist deep inside an attrset
  findMaxPrevDepth = attrs:
    if builtins.hasAttr "prev" attrs && builtins.isAttrs attrs.prev then
      1 + findMaxPrevDepth attrs.prev
    else
      0;

  # baseName: The original package root (e.g., "tinycc")
  # currentDepth: How many 'prev' layers deep we currently are
  # maxDepth: The total number of 'prev' layers found for this package
  flattenAttrs = baseName: currentDepth: maxDepth: attrs:
    lib.concatMapAttrs (name: value:
      let
        isPrev = name == "prev";
        
        # Calculate parameters for the next iteration
        nextDepth = if isPrev then currentDepth + 1 else currentDepth;
        
        # If we are at the top level, discover the max depth for this package chain
        nextMaxDepth = if baseName == "" && builtins.isAttrs value then 
          findMaxPrevDepth value 
        else 
          maxDepth;

        # Track the name of the tool/file inside the attribute set
        nextBaseName = 
          if baseName == "" then name
          else if isPrev then baseName  # Keep the root name, don't append "-stageX" yet
          else "${baseName}/${name}";    # For other nested attributes like sub-tools

        # Calculate the chronological bootstrap stage
        stageNum = nextMaxDepth - nextDepth;
        
        # Format the final name cleanly only when we hit a derivation 
# (if derivation is a target/match condition)
        makeFinalKey = if nextDepth == 0 then nextBaseName else "${nextBaseName}-stage${toString stageNum}";
      in
      if lib.isDerivation value then
        { "${makeFinalKey}" = value; }
      else if builtins.isAttrs value then
        flattenAttrs nextBaseName nextDepth nextMaxDepth value
      else
        {}
    ) attrs;
in
flattenAttrs "" 0 0
```

By "could be cleaner", I'm thinking about what would make this more generally useful, and what "component args", and return values the optimally reusable generic recursion function would take and return.

**Args given**:

Starting point: the attrset to start recursing from.

Recurse-Condition: A function determining whether we choose to continue traversing the current subtree. Which is checked - after checking if we even can continue recursing.

Matcher(s)/EffectCondition: A function, or attrset of functions, used to determine whether we apply our effect(s) to the given/current node.

Thinking for best reuse, this could basically accept all checks and actions as "plugin" functions. 

Take paired attrsets of named functions, and effects, so that any time a condition is matched we can trigger the paired effect on the node that triggered it.

Effects/Actions/Transform: The effect or action to take on chosen attrs/those that return true for a given condition.

Each of these defaults to null/no-op, so irrelevant logic is never evaluated.

That way, it could practically behave as a "lightweight" but flexible function, which is practically adaptable to ALL attribute recursion tasks. 

You give a plugin function/adapter for each of the various tasks that recursion is used for.

At each node along the way, we evaluate checks, determine whether we can recurse any further, whether we should, what effect conditions have matched, apply any matching effects/transformations, and then continue.
