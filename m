From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acltoolkit: migrate to pyproject = true;
Date: Sat, 02 May 2026 00:21:05 +0000
Message-ID: <515676.patch.429b036fa1b3@nixpkgs.nixlore.dev>
In-Reply-To: <515676@nixpkgs.nixlore.dev>
References: <515676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515676/commits/429b036fa1b3fd448274d124e97f7035419fdcfb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acltoolkit/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/acltoolkit/package.nix b/pkgs/by-name/ac/acltoolkit/package.nix
index 0c0e92304814..67505709888f 100644
--- a/pkgs/by-name/ac/acltoolkit/package.nix
+++ b/pkgs/by-name/ac/acltoolkit/package.nix
@@ -7,7 +7,9 @@
 python3.pkgs.buildPythonPackage {
   pname = "acltoolkit";
   version = "0-unstable-2023-02-03";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = with python3.pkgs; [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "zblurx";
@@ -21,7 +23,7 @@ python3.pkgs.buildPythonPackage {
     sed -i -e "s/==[0-9.]*//" setup.py
   '';
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     asn1crypto
     dnspython
     impacket
