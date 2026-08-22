From: "JocimSus" <joe.susatiyo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebrowser-quantum: add updateScript
Date: Sat, 22 Aug 2026 08:58:52 +0000
Message-ID: <555334.patch.b41398f9f5e5@nixpkgs.nixlore.dev>
In-Reply-To: <555334@nixpkgs.nixlore.dev>
References: <555334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555334/commits/b41398f9f5e5dc90c5caefd0f34dee01ab070e6c
X-GitHub-Login: JocimSus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebrowser-quantum/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fi/filebrowser-quantum/package.nix b/pkgs/by-name/fi/filebrowser-quantum/package.nix
index a38354409ddd..704b35f640f8 100644
--- a/pkgs/by-name/fi/filebrowser-quantum/package.nix
+++ b/pkgs/by-name/fi/filebrowser-quantum/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   buildNpmPackage,
+  nix-update-script,
 }:
 
 let
@@ -65,6 +66,8 @@ buildGoModule {
     "-X github.com/gtsteffaniak/filebrowser/backend/version.Version=testing"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Access and manage your files from the web";
     homepage = "https://github.com/gtsteffaniak/filebrowser";
