From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] prow: add updateScript
Date: Wed, 12 Nov 2025 14:46:58 +0000
Message-ID: <460953.patch.5d891d741934@nixpkgs.nixlore.dev>
In-Reply-To: <460953@nixpkgs.nixlore.dev>
References: <460953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460953/commits/5d891d74193408baca6dea9e68363f82d5b32b4a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prow/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pr/prow/package.nix b/pkgs/by-name/pr/prow/package.nix
index 55e138ccfcd6..4971b66ac639 100644
--- a/pkgs/by-name/pr/prow/package.nix
+++ b/pkgs/by-name/pr/prow/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   git,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -64,6 +65,12 @@ buildGoModule rec {
 
   nativeCheckInputs = [ git ];
 
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
+  };
+
   meta = {
     description = "Kubernetes based CI/CD system developed to serve the Kubernetes community";
     longDescription = ''
