From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-to-sops: init at 2.0.0
Date: Sat, 16 Aug 2025 10:09:46 +0000
Message-ID: <433178.rc2280343761@nixpkgs.nixlore.dev>
In-Reply-To: <433178.rc2279652501@nixpkgs.nixlore.dev>
References: <433178@nixpkgs.nixlore.dev> <433178.rc2279652501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433178#discussion_r2280343761
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch b/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch
> @@ -0,0 +1,22 @@
> [...]
> +-]
> +-dependencies = [
> +-
> +-]
> ++authors = [{ name = "Taras Glek" }]
> ++license = "MIT"
> ++dependencies = []
> +

Ah, I see. This is a patch that you've already landed upstream: https://github.com/tarasglek/github-to-sops/pull/24

Thanks for upstreaming your patches!

---

In this case, it's better to use `fetchpatch` or `fetchpatch2` (as per ["fetching patches"](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches) in the `pkgs` README):

> In the interest of keeping our maintenance burden and the size of Nixpkgs to a minimum, patches already merged upstream or published elsewhere _should_ be retrieved using `fetchpatch2`

```diff
diff --git a/pkgs/by-name/gi/github-to-sops/package.nix b/pkgs/by-name/gi/github-to-sops/package.nix
index a0102164bcbf..a347a655f61e 100644
--- a/pkgs/by-name/gi/github-to-sops/package.nix
+++ b/pkgs/by-name/gi/github-to-sops/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   python3Packages,
   sops,
   versionCheckHook,
@@ -27,7 +28,11 @@ python3Packages.buildPythonApplication rec {
   ];
 
   patches = [
-    ./use-compliant-license-schema.patch
+    (fetchpatch2 {
+      name = "use-compliant-license-schema.patch";
+      url = "https://github.com/tarasglek/github-to-sops/commit/798c864f1537f668fbaf7802651ec8beb998a7af.patch?full_index=1";
+      hash = "sha256-udBO5dN8RCclXpkTj/gU6zcUcaoM+G9jPEw4dCZ+oT4=";
+    })
   ];
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch b/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch
deleted file mode 100644
index 23b1486da6ef..000000000000
--- a/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 5f4c177..573b655 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -4,14 +4,9 @@ version = "2.0.0"
- description = "Standalone (no-dependencies beyond Python) script fetches SSH keys of GitHub repository contributors and generates SOPS-compatible SSH key files."
- readme = "README.md"
- requires-python = ">=3.8"
--authors = [{name = "Taras Glek"}]
--license = {text = "MIT"}
--classifiers = [
--    "License :: OSI Approved :: MIT License"
--]
--dependencies = [
--
--]
-+authors = [{ name = "Taras Glek" }]
-+license = "MIT"
-+dependencies = []
- 
- [build-system]
- requires = ["setuptools", "wheel"]
```
