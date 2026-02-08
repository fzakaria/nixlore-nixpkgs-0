From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 08 Feb 2026 18:53:48 +0000
Message-ID: <478109.rc2779667475@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720816875@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720816875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2779667475
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -20,22 +24,22 @@ let
> [...]
> +  nodesAndContainers =
> +    let
> +      nodeNames = lib.attrNames nodes;
> +      containerNames = lib.attrNames containers;
> +      conflictingNames = lib.intersectLists nodeNames containerNames;
> +      message = "`nodes` and `containers` must have unique names. Conflicting names: ${lib.concatStringsSep " " conflictingNames}";
> +    in
> +    lib.throwIfNot (builtins.length conflictingNames == 0) message (nodes // containers);

OK, so boith on master and this branch, the behavior with too many nodes seems broken:

```nix
with import ./. {};
testers.runNixOSTest {
  name = "foo";
  nodes = lib.listToAttrs (builtins.genList (n: lib.nameValuePair "node${toString n}" {}) 256);
  testScript = ''
    start_all()
  '';
}
```

and that fails with

```
       error: attribute 'node98' missing
       at /home/ma27/Projects/nixpkgs/nixos/lib/testing/network.nix:141:21:
          140|           readOnly = true;
          141|           default = nodeNumbers.${config.virtualisation.test.nodeName};
             |                     ^
          142|           description = ''
       Did you mean one of node18, node198, node28, node38 or node48?
```

It took me a moment to realize why this error specifically: `node98` is on a lexicographic sort behind `node256`, so `node98` and `node99` do not exist in `nodeNumbers`.

I guess this warrants a bugreport (to handle this in a more graceful manner for instance), but nothing to be fixed here.
