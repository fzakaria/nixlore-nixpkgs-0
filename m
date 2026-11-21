From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-termfilechooser: set sysconfdir to /etc
Date: Sat, 21 Nov 2026 20:02:58 +0000
Message-ID: <591443.patch.a18ed57ad76c@nixpkgs.nixlore.dev>
In-Reply-To: <591443@nixpkgs.nixlore.dev>
References: <591443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591443/commits/a18ed57ad76c89da5201b0a8a93197412940150a
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../xd/xdg-desktop-portal-termfilechooser/package.nix        | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
index ab96729ba3c6..6cc71dbfc144 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
@@ -35,7 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     systemdLibs
   ];
 
-  mesonFlags = [ "-Dsd-bus-provider=libsystemd" ];
+  mesonFlags = [
+    "-Dsd-bus-provider=libsystemd"
+    "-Dsysconfdir=/etc"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
