From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] budgie-systemmonitor-applet: Support budgie-desktop 10.9.4
Date: Sun, 09 Nov 2025 15:33:09 +0000
Message-ID: <460083.patch.1975bdfb8a86@nixpkgs.nixlore.dev>
In-Reply-To: <460083@nixpkgs.nixlore.dev>
References: <460083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460083/commits/1975bdfb8a86160644a12b9b4af3ce292f0d3188
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to budgie-2.0.
---
 pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix b/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix
index 14ca2c0c4188..462a6daa5bf8 100644
--- a/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix
@@ -50,8 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749
+    # https://github.com/prateekmedia/budgie-systemmonitor-applet/issues/4
     substituteInPlace meson.build \
-      --replace-fail "dependency('libpeas-1.0', version: '>= 1.8.0')" "dependency('libpeas-2')"
+      --replace-fail "dependency('libpeas-1.0', version: '>= 1.8.0')" "dependency('libpeas-2')" \
+      --replace-fail "dependency('budgie-1.0', version: '>= 2')" "dependency('budgie-2.0')"
   '';
 
   passthru = {
