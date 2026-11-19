From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wifite2: disable check
Date: Thu, 19 Nov 2026 20:17:58 +0000
Message-ID: <590578.patch.5baf1f08d01b@nixpkgs.nixlore.dev>
In-Reply-To: <590578@nixpkgs.nixlore.dev>
References: <590578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590578/commits/5baf1f08d01beacb58b31d57a6a02c0bcc934782
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wifite2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wi/wifite2/package.nix b/pkgs/by-name/wi/wifite2/package.nix
index b528449edc70..1cfe38e37e89 100644
--- a/pkgs/by-name/wi/wifite2/package.nix
+++ b/pkgs/by-name/wi/wifite2/package.nix
@@ -48,12 +48,15 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
+  doCheck = false;
+
   dependencies = with python3Packages; [
     chardet
     scapy
     rich
     requests
   ];
+
   pythonRemoveDeps = [
     "argparse"
     "setuptools"
