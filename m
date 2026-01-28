From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: init at 0.1.1-beta
Date: Wed, 28 Jan 2026 07:47:31 +0000
Message-ID: <484301.c3809576542@nixpkgs.nixlore.dev>
In-Reply-To: <484301@nixpkgs.nixlore.dev>
References: <484301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484301#issuecomment-3809576542
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-adding the `removeReferencesTo` still leads to a large closure with all the OCaml dependencies. This sort of cleanup shouldn’t be a specific package’s responsibility… seems something might need to be in `buildDunePackage`.

```diff
diff --git i/pkgs/by-name/ni/nixtamal/package.nix w/pkgs/by-name/ni/nixtamal/package.nix
index a1a7416781ab..b50f1e2a5d68 100644
--- i/pkgs/by-name/ni/nixtamal/package.nix
+++ w/pkgs/by-name/ni/nixtamal/package.nix
@@ -8,6 +8,8 @@
   nix-prefetch-darcs,
   nix-prefetch-git,
   nix-prefetch-pijul,
+  ocaml,
+  removeReferencesTo,
   testers,
   nixtamal,
 }:
@@ -28,6 +30,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
+    removeReferencesTo
     # For manpages
     python3Packages.docutils
     python3Packages.pygments
@@ -77,6 +80,10 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     }
   '';
 
+  postFixup = ''
+    find "$out" -type f -exec remove-references-to -t ${ocaml} '{}' +
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = nixtamal;
     command = "${nixtamal.meta.mainProgram} --version";
```
