From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass: init at 14.2.0
Date: Tue, 11 Aug 2026 15:05:52 +0000
Message-ID: <442730.c5254968169@nixpkgs.nixlore.dev>
In-Reply-To: <442730@nixpkgs.nixlore.dev>
References: <442730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442730#issuecomment-5254968169
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright @dotlambda, @fraggerfox. I removed the commit that added `__structuredAttrs = true;`m which leaves [5ba89d5](https://github.com/NixOS/nixpkgs/commit/5ba89d5ce2e0f7863a289940c19a0d4ac67c9e1d). That should make the comments from `nixpkgs-review` valid again. Thanks!

Hello again @ivarmedi 

Apologies for bringing this up again, but I think now the CI goes green, since the https://github.com/NixOS/nixpkgs/issues/519801 issue seems to have been fixed.

I created a PR to test this out https://github.com/NixOS/nixpkgs/pull/551500 which is based on your current implementation (just updated the version and hashes). I have put the diff below for your reference.

Would you be willing to apply the diff and push again into this PR? (And hopefully the CI remains green. 🤞)

```diff
=== package.nix diff (PR 442730 -> PR 551500) ===
--- /tmp/pr442730-files/pkgs/by-name/yo/yopass/package.nix	2026-08-11 16:55:15
+++ /tmp/pr551500-files/pkgs/by-name/yo/yopass/package.nix	2026-08-11 16:55:24
@@ -6,12 +6,12 @@
   lib,
 }:
 let
-  version = "14.2.0";
+  version = "14.8.0";
   src = fetchFromGitHub {
     owner = "jhaals";
     repo = "yopass";
     tag = version;
-    hash = "sha256-cctouzn2HGV08Ytns2ZzvbnIj88/GRnUio2vHzeS3nA=";
+    hash = "sha256-YZeSGcQcAsOmIwhhVpGN7bxlNGsWIJNAwUBxJM/7314=";
   };
 
   website = callPackage ./website.nix { inherit src version; };
@@ -20,8 +20,11 @@
   inherit version src;
   pname = "yopass";
 
-  vendorHash = "sha256-U+P6Ioj1hXWtlUtCbG8gD9ORugkJMbqWeXSC1pPmMig=";
+  __structuredAttrs = true;
+  strictDeps = true;
 
+  vendorHash = "sha256-mR17QPGZNJ9Vx6y6mExvZDKReVxdUif8aQ6VMfKVgcM=";
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   subPackages = [

=== website.nix diff (PR 442730 -> PR 551500) ===
--- /tmp/pr442730-files/pkgs/by-name/yo/yopass/website.nix	2026-08-11 16:55:15
+++ /tmp/pr551500-files/pkgs/by-name/yo/yopass/website.nix	2026-08-11 16:55:24
@@ -16,7 +16,7 @@
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-uNtQCAu2LtE8O7AjGaXnlKsHxc5nX2AxEb+3awyNBOA=";
+    hash = "sha256-x3ouozoDreaeeqoh8osXOqEYphy6vTalLMjQt5vowkg=";
   };
 
   nativeBuildInputs = [
```

I would be happy to post the `nixpkgs-review` once you apply the patch and update the PR and hopefully this time we can get it approved and merged.

Thank you again for your patience!
