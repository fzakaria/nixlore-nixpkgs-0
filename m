From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: 0.1.1 -> 0.2.1
Date: Sat, 10 Oct 2026 00:22:55 +0000
Message-ID: <571486.r5476580199@nixpkgs.nixlore.dev>
In-Reply-To: <571486@nixpkgs.nixlore.dev>
References: <571486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571486#pullrequestreview-5476580199
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nix build '.#gh-stack'` is failing with:
```
Running phase: installPhase
ERROR: installSkill: error: no skillBase given and $pname is unset
```

This is a nixpkgs bug that is already present on `master` (#572301). Due to the new `vendorHash`, Nix needs to rebuild the `go-modules` derivation, which does not have a `pname`.

Here is a workaround until the problem is addressed:
```patch
diff --git i/pkgs/by-name/gh/gh-stack/package.nix w/pkgs/by-name/gh/gh-stack/package.nix
index e91a6f477c2b..a52aabbc5dd4 100644
--- i/pkgs/by-name/gh/gh-stack/package.nix
+++ w/pkgs/by-name/gh/gh-stack/package.nix
@@ -23,6 +23,11 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-Otstml5TSTJeYsP9o94aUperP1MgT2axa/wqALEnXYk=";
 
+  # the go-modules derivation inherits the installAgentSkills hook but has no pname
+  overrideModAttrs = _: {
+    dontInstallAgentSkills = true;
+  };
+
   ldflags = [
     "-s"
     "-X=github.com/github/gh-stack/cmd.Version=${finalAttrs.version}"
```
