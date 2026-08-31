From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_bgutil-ytdlp-pot-provider_1.3.1_=E2=86=92_1.3.2?=
Date: Mon, 31 Aug 2026 22:55:21 +0000
Message-ID: <558607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558607
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

bgutil-ytdlp-pot-provider

### Upstream version

1.3.2

### Nixpkgs version

1.3.1

### Changelog

old version not working now with yt-dlp yt videos download

### Additional context

```
--- old_bgutil-ytdlp-pot-provider.nix   2026-09-01 01:27:36.689594809 +0300
+++ bgutil-ytdlp-pot-provider.nix       2026-09-01 01:28:49.084269524 +0300
@@ -12,25 +12,26 @@
   pixman,
   pkg-config,
   yt-dlp,
+  makeWrapper,
 }:

 buildPythonPackage rec {
   pname = "bgutil-ytdlp-pot-provider";
-  version = "1.3.1";
+  version = "1.3.2";
   pyproject = true;

   src = fetchFromGitHub {
     owner = "Brainicism";
     repo = "bgutil-ytdlp-pot-provider";
     tag = version;
-    hash = "sha256-dhpataQ1HSCRPnm4k3K/NMaQPQdNrx8C4q855l7kbbQ=";
+    hash = "sha256-vlhuw0Ci/xfPgLxjeW7E+Pz9Fo6yeME3cyVRf8NAAPU=";
   };

   npmDeps = fetchNpmDeps {
     name = "${pname}-${version}-npm-deps";
     src = src + "/server";
     npmDepsFetcherVersion = 2;
-    hash = "sha256-Qwwi6W+Oeu6ZeLmZP5vEfAKOJyivbULR5mlk7tcVIE8=";
+    hash = "sha256-hpXVvhJm66+ETJdGAbEa/QZ4rxOYBD8RJqSItlNpoOg=";
   };

   npmRoot = "server";
@@ -39,6 +40,7 @@
     nodejs
     npmHooks.npmConfigHook
     pkg-config
+    makeWrapper
   ];

   buildInputs = [
@@ -54,6 +56,9 @@

   doCheck = false; # no tests

+  # 1.3.2: hatchling expects README.md inside plugin/
+  postPatch = '' cp -v README.md plugin/README.md '';
+
   preBuild = ''
     cd server
     npx tsc
```

P.S not see @hexa maintainer from meta.maintainers at nixpkgs

### Notify maintainers

@SuperSandro2000

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558607
