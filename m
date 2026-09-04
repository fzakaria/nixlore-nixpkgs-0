From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/problems: use generated problems for legacy field values
Date: Fri, 04 Sep 2026 11:43:45 +0000
Message-ID: <557381.c5539956376@nixpkgs.nixlore.dev>
In-Reply-To: <557381@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381#issuecomment-5539956376
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you mean? Wouldn't that just be wrapping the actual function with yet another thunk? I don't see how we can access problems without passing a concrete attrs instance.

I didn't explain myself very well. We can change `genAutomaticProblems` to partially apply `config` when it's passed, like so:
```nix
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 887242e53684..9ae0b5d7b6d3 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -149,10 +149,17 @@ rec {
   );
 
   genAutomaticProblems =
-    config: attrs:
+    config:
+    let
+      # only perform the logic that requires config once
+      automaticProblems' = map (
+        problem: problem // { condition = problem.condition config; }
+      ) automaticProblems;
+    in
+    attrs:
     listToAttrs (
       map (problem: lib.nameValuePair problem.kindName problem.value) (
-        filter (problem: problem.condition config attrs) automaticProblems
+        filter (problem: problem.condition attrs) automaticProblems'
       )
     );
 

```
This is meaningful for automatic problems like `broken`, where if `allowBroken == true`, then it can just do `attrs: false`.
