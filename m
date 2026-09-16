From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanilla-wiiu: init at 0-unstable-2026-09-03
Date: Wed, 16 Sep 2026 05:05:18 +0000
Message-ID: <560207.r5218660369@nixpkgs.nixlore.dev>
In-Reply-To: <560207@nixpkgs.nixlore.dev>
References: <560207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560207#pullrequestreview-5218660369
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried to build but the patch was rejected. So I bumped the version to the latest main since it's on master anyways (with `nix-update -u vanilla-wiiu`), then applied the following changes

```diff
diff --git a/pkgs/by-name/va/vanilla-wiiu/hostap-nix-source.patch b/pkgs/by-name/va/vanilla-wiiu/hostap-nix-source.patch
index d59f35bb3b..2bbae788c5 100644
--- a/pkgs/by-name/va/vanilla-wiiu/hostap-nix-source.patch
+++ b/pkgs/by-name/va/vanilla-wiiu/hostap-nix-source.patch
@@ -1,14 +1,14 @@
 --- a/pipe/linux/CMakeLists.txt
 +++ b/pipe/linux/CMakeLists.txt
-@@ -99,10 +99,7 @@
+@@ -121,10 +121,7 @@
      #       setting GIT_DIR=. which fucks this up. So we have to write our own
      #       DOWNLOAD_COMMAND which explicitly unsets GIT_DIR to solve that.
      #GIT_REPOSITORY https://github.com/vanilla-wiiu/drc-hostap.git
 -    DOWNLOAD_COMMAND
 -        ${CMAKE_COMMAND} -E remove_directory "${HOSTAP_DIR}" &&
--        ${CMAKE_COMMAND} -E env --unset=GIT_DIR -- ${GIT_EXECUTABLE} clone https://github.com/vanilla-wiiu/drc-hostap.git "${HOSTAP_DIR}" &&
--        ${CMAKE_COMMAND} -E env --unset=GIT_DIR -- ${GIT_EXECUTABLE} -C "${HOSTAP_DIR}" checkout 257096accc39f9c2750a7718ff5751108d15f668
+-        ${CMAKE_COMMAND} -E env --unset=GIT_DIR ${GIT_EXECUTABLE} clone https://github.com/vanilla-wiiu/drc-hostap.git "${HOSTAP_DIR}" &&
+-        ${CMAKE_COMMAND} -E env --unset=GIT_DIR ${GIT_EXECUTABLE} -C "${HOSTAP_DIR}" checkout a2f705daa143791180754100194c91714f7e8801
 +    DOWNLOAD_COMMAND ${CMAKE_COMMAND} -E copy_directory @DRC_HOSTAP_SRC@ "${HOSTAP_DIR}"
      CONFIGURE_COMMAND ${CMAKE_COMMAND} -E copy_if_different conf/wpa_supplicant.config wpa_supplicant/.config
-     BUILD_COMMAND env ${HOSTAP_ENV} make -C wpa_supplicant -j${CMAKE_BUILD_PARALLEL_LEVEL} libwpa_supplicant.a libwpa_client.a
-     INSTALL_COMMAND ""
+     BUILD_COMMAND env ${HOSTAP_ENV} make -C wpa_supplicant clean &&
+         env ${HOSTAP_ENV} make -C wpa_supplicant -j${CMAKE_BUILD_PARALLEL_LEVEL} libwpa_supplicant.a libwpa_client.a
diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
index cfc8631ada..e6927b2b26 100644
--- a/pkgs/by-name/va/vanilla-wiiu/package.nix
+++ b/pkgs/by-name/va/vanilla-wiiu/package.nix
@@ -23,7 +23,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vanilla-wiiu";
-  version = "0-unstable-2026-09-03";
+  version = "0-unstable-2026-09-13";
   __structuredAttrs = true;
   strictDeps = true;

@@ -35,8 +35,8 @@
   src = fetchFromGitHub {
     owner = "vanilla-wiiu";
     repo = "vanilla";
-    rev = "a055ed60e7d19e50cb890a26a5f03ca1c6d24116";
-    hash = "sha256-hEDIDeHMrdC04LoFF9+s7WhFJ8TooURYqEEAFWFB9Gg=";
+    rev = "7151067c1f395ac25b92c4bc60a6c0d31f5847fd";
+    hash = "sha256-ft1EAJLuY5BGXl6PQuD18kS7Tjmessmmqpq7jbgJ+GQ=";
     fetchSubmodules = true;
   };
```
