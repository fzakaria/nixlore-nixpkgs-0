From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] docs/build-helpers/appimage: suggest src is .AppImage in releases page
Date: Wed, 13 May 2026 09:27:14 +0000
Message-ID: <519730.patch.cf7b62c290bb@nixpkgs.nixlore.dev>
In-Reply-To: <519730@nixpkgs.nixlore.dev>
References: <519730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519730/commits/cf7b62c290bb162418b5f55533d2b622edd546d9
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/images/appimagetools.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/build-helpers/images/appimagetools.section.md b/doc/build-helpers/images/appimagetools.section.md
index bd6039ffe1f1..f27c52eacd86 100644
--- a/doc/build-helpers/images/appimagetools.section.md
+++ b/doc/build-helpers/images/appimagetools.section.md
@@ -12,7 +12,7 @@ The `appimageTools` API is unstable and may be subject to backwards-incompatible
 
 Use `wrapType2` to wrap any AppImage.
 This will create a FHS environment with many packages [expected to exist](https://github.com/AppImage/pkg2appimage/blob/master/excludelist) for the AppImage to work.
-`wrapType2` expects a function or an attrset with the `src` attribute, and either a `name` attribute or `pname` and `version` attributes.
+`wrapType2` expects a function or an attrset with the `src` attribute (pointing to an AppImage file), and either a `name` attribute or `pname` and `version` attributes.
 
 It will eventually call into [`buildFHSEnv`](#sec-fhs-environments), and any extra attributes in the argument to `wrapType2` will be passed through to it.
 This means that you can pass the `extraInstallCommands` attribute, for example, and it will have the same effect as described in [`buildFHSEnv`](#sec-fhs-environments).
@@ -24,7 +24,7 @@ However, [those were unified early 2020](https://github.com/NixOS/nixpkgs/pull/8
 
 :::{.example #ex-wrapping-appimage-from-github}
 
-# Wrapping an AppImage from GitHub
+# Wrapping an AppImage from GitHub releases page
 
 ```nix
 { appimageTools, fetchurl }:
