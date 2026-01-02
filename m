From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixpkgs/river-classic: make use sample config
Date: Fri, 02 Jan 2026 16:10:56 +0000
Message-ID: <476267.patch.12896b5a92bb@nixpkgs.nixlore.dev>
In-Reply-To: <476267@nixpkgs.nixlore.dev>
References: <476267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476267/commits/12896b5a92bba7ba12a719b45e3f01384c228dc2
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-classic/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ri/river-classic/package.nix b/pkgs/by-name/ri/river-classic/package.nix
index 408e3c67ff70..3a38889ec3ab 100644
--- a/pkgs/by-name/ri/river-classic/package.nix
+++ b/pkgs/by-name/ri/river-classic/package.nix
@@ -71,6 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     install contrib/river.desktop -Dt $out/share/wayland-sessions
+
+    # Update the desktop file to use the installed example config
+    substituteInPlace $out/share/wayland-sessions/river.desktop \
+          --replace-fail "Exec=river" "Exec=$out/bin/river -c $out/lib/river/example/init"
   '';
 
   doInstallCheck = true;
