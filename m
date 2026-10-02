From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gummy: fix build by pinning fmt_11
Date: Fri, 02 Oct 2026 11:08:07 +0000
Message-ID: <569402.patch.054bb2608ffa@nixpkgs.nixlore.dev>
In-Reply-To: <569402@nixpkgs.nixlore.dev>
References: <569402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569402/commits/054bb2608ffae59d0ec56d341b8d908e894ae30e
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gummy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/gummy/package.nix b/pkgs/by-name/gu/gummy/package.nix
index 9bd5b6abb824..b226d12afe7d 100644
--- a/pkgs/by-name/gu/gummy/package.nix
+++ b/pkgs/by-name/gu/gummy/package.nix
@@ -12,7 +12,7 @@
   coreutils,
   cli11,
   ddcutil,
-  fmt,
+  fmt_11,
   nlohmann_json,
   spdlog,
   udevCheckHook,
@@ -38,12 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cli11
     ddcutil
-    fmt
+    fmt_11
     libx11
     libxext
     nlohmann_json
     sdbus-cpp
-    spdlog
+    (spdlog.override { fmt = fmt_11; })
     udev
     libxcb-image
   ];
