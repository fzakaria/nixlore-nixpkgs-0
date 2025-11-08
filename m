From: "Ben Brown" <ben@demerara.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bluetui: install .desktop file
Date: Sat, 08 Nov 2025 23:17:08 +0000
Message-ID: <459901.patch.83e7503ab17e@nixpkgs.nixlore.dev>
In-Reply-To: <459901@nixpkgs.nixlore.dev>
References: <459901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459901/commits/83e7503ab17ecba5bea977ba0783f07b32872e4a
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluetui/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bl/bluetui/package.nix b/pkgs/by-name/bl/bluetui/package.nix
index 8dd3f6d5b753..e364fa4cdc22 100644
--- a/pkgs/by-name/bl/bluetui/package.nix
+++ b/pkgs/by-name/bl/bluetui/package.nix
@@ -27,6 +27,10 @@ rustPlatform.buildRustPackage rec {
     dbus
   ];
 
+  postInstall = ''
+    install -Dm444 bluetui.desktop -t $out/share/applications
+  '';
+
   meta = {
     description = "TUI for managing bluetooth on Linux";
     homepage = "https://github.com/pythops/bluetui";
