From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pods: add passthru.updateScript
Date: Sun, 26 Oct 2025 15:03:53 +0000
Message-ID: <455899.patch.ad65ace31226@nixpkgs.nixlore.dev>
In-Reply-To: <455899@nixpkgs.nixlore.dev>
References: <455899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455899/commits/ad65ace31226470f314ce6cf11c5b82c4955fa02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd1dd973f93344d1354888cc22a298bef9f708c6)
---
 pkgs/by-name/po/pods/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/pods/package.nix b/pkgs/by-name/po/pods/package.nix
index 7661c420a333..65624a8d27ef 100644
--- a/pkgs/by-name/po/pods/package.nix
+++ b/pkgs/by-name/po/pods/package.nix
@@ -16,6 +16,7 @@
   libadwaita,
   libpanel,
   vte-gtk4,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -55,6 +56,10 @@ stdenv.mkDerivation rec {
     vte-gtk4
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Podman desktop application";
     homepage = "https://github.com/marhkb/pods";
