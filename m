From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: fix build in aarch64-darwin
Date: Mon, 13 Apr 2026 13:50:42 +0000
Message-ID: <509581.patch.f4b2fb6091a7@nixpkgs.nixlore.dev>
In-Reply-To: <509581@nixpkgs.nixlore.dev>
References: <509581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509581/commits/f4b2fb6091a75d417f4ab9d7b5a550be1c302c0f
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/509569
---
 pkgs/by-name/ze/zeal/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
index d8138090e767..94ea145d5056 100644
--- a/pkgs/by-name/ze/zeal/package.nix
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -11,6 +11,7 @@
   libpthread-stubs,
   libxcb-keysyms,
   qt6,
+  fetchpatch,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zeal";
@@ -23,6 +24,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FGg89bluN2IJJtkjwPa6dC83CBLdOr+LW5ArUKp4awk=";
   };
 
+  patches = [
+    # https://github.com/zealdocs/zeal/issues/1813
+    # Can likely remove with 0.9
+    (fetchpatch {
+      name = "fix-activateShortcut-protected.patch";
+      url = "https://github.com/zealdocs/zeal/commit/f3714111ecad65ddedde43fc7c4f8c5bd240ff64.patch";
+      hash = "sha256-DKTvanO14NRFhiHayJIWXWO7gQSRyjCQ1XFAiEN86XI=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
