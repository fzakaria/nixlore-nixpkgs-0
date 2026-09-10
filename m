From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brokkr-flash: init at 2.5.0
Date: Thu, 10 Sep 2026 15:44:53 +0000
Message-ID: <557450.rc3980877195@nixpkgs.nixlore.dev>
In-Reply-To: <557450.rc3979565720@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev> <557450.rc3979565720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450#discussion_r3980877195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  };
> +  fmtSrc = fetchFromGitHub {
> +    owner = "fmtlib";
> +    repo = "fmt";
> +    tag = "12.1.0";
> +    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
> +  };
> +in

We have multiple versions of fmt. The following works and I see no reason to not do it like that:

```diff
diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix
index 0501d2d149ad..8fd478a0d1ea 100644
--- a/pkgs/by-name/br/brokkr-flash/package.nix
+++ b/pkgs/by-name/br/brokkr-flash/package.nix
@@ -5,24 +5,13 @@
   copyDesktopItems,
   makeDesktopItem,
   cmake,
+  fmt_11,
   qt6,
+  spdlog,
   icoutils,
   debug ? false,
 }:
-let
-  spdlogSrc = fetchFromGitHub {
-    owner = "gabime";
-    repo = "spdlog";
-    tag = "v1.17.0";
-    hash = "sha256-bL3hQmERXNwGmDoi7+wLv/TkppGhG6cO47k1iZvJGzY=";
-  };
-  fmtSrc = fetchFromGitHub {
-    owner = "fmtlib";
-    repo = "fmt";
-    tag = "12.1.0";
-    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
-  };
-in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "brokkr-flash";
   version = "2.4.8";
@@ -52,8 +41,8 @@
   cmakeBuildType = if debug then "Debug" else "Release";

   cmakeFlags = [
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SPDLOG" spdlogSrc.outPath)
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FMT" fmtSrc.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SPDLOG" "${spdlog.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FMT" "${fmt_11.src}")
   ];

   postInstall = ''

```
