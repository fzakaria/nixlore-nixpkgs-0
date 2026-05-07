From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailmanPackages.postorius: backport security fix
Date: Thu, 07 May 2026 06:28:36 +0000
Message-ID: <517558.patch.9bd2d7dea3d9@nixpkgs.nixlore.dev>
In-Reply-To: <517558@nixpkgs.nixlore.dev>
References: <517558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517558/commits/9bd2d7dea3d9d1b7935866ef2994b19ae5c313c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 950196cec3c790150988ec2c635f0df86782055e)
---
 pkgs/servers/mail/mailman/postorius.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/mail/mailman/postorius.nix b/pkgs/servers/mail/mailman/postorius.nix
index 84944c14b9af..c4f692735f79 100644
--- a/pkgs/servers/mail/mailman/postorius.nix
+++ b/pkgs/servers/mail/mailman/postorius.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchPypi,
+  fetchpatch,
   nixosTests,
 }:
 
@@ -17,6 +18,15 @@ buildPythonPackage rec {
     hash = "sha256-GmbIqO+03LgbUxJ1nTStXrYN3t2MfvzbeYRAipfTW1o=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "security-fix.patch";
+      url = "https://gitlab.com/mailman/postorius/-/commit/c4706abd05ba6bcf472fc674b160d3a9d6a4868b.patch";
+      excludes = [ "src/postorius/doc/news.rst" ];
+      hash = "sha256-M8C7mO/KoVhl1YtZ5x3wqL+aBkepJ/7NoIRUmd0JpiM=";
+    })
+  ];
+
   propagatedBuildInputs = [
     django-mailman3
     readme-renderer
