From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/69] mir_2_15: Fix build on GCC15
Date: Sun, 28 Dec 2025 20:27:27 +0000
Message-ID: <474878.patch.4888f5363252@nixpkgs.nixlore.dev>
In-Reply-To: <474878@nixpkgs.nixlore.dev>
References: <474878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474878/commits/4888f5363252c2c4825ffc6540a76c742d12e6a0
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 5643188690f0..a531d347cd3a 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -215,6 +215,13 @@ stdenv.mkDerivation (
       ))
     ];
 
+    env.NIX_CFLAGS_COMPILE = lib.optionalString (lib.strings.versionOlder version "2.20.0") (toString [
+      # std::wstring_convert<std::codecvt_utf8[...]> in src/server/shell/decoration/renderer.cpp is deprecated in C++17, removed in C++26
+      # Upstream just disabled the warning for now: https://github.com/canonical/mir/commit/e8d1a2255a48991f20889e5844b0d69f5f75d01f
+      # File got ripped apart and shuffled around between 2.15 and 2.20, so can't just add as patch
+      "-Wno-error=deprecated-declarations"
+    ]);
+
     doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
     disabledTests = lib.optionals (lib.strings.versionAtLeast version "2.25.0") [
