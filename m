From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-mitm: 5.0.1 -> 6.0.0
Date: Tue, 06 Oct 2026 06:14:22 +0000
Message-ID: <570779.patch.5a36162055e9@nixpkgs.nixlore.dev>
In-Reply-To: <570779@nixpkgs.nixlore.dev>
References: <570779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570779/commits/5a36162055e9228c855db088d20a92e5bcf6c717
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ssh-mitm/ssh-mitm/blob/6.0.0/CHANGELOG.md
---
 pkgs/by-name/ss/ssh-mitm/package.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-mitm/package.nix b/pkgs/by-name/ss/ssh-mitm/package.nix
index 59d7f3a23eb1..b88c0daa6ebc 100644
--- a/pkgs/by-name/ss/ssh-mitm/package.nix
+++ b/pkgs/by-name/ss/ssh-mitm/package.nix
@@ -8,16 +8,21 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ssh-mitm";
-  version = "5.0.1";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ssh-mitm";
     repo = "ssh-mitm";
     tag = finalAttrs.version;
-    hash = "sha256-FmxVhYkPRZwS+zFwuId9nRGN832LRkgCNgDYb8Pg01U=";
+    hash = "sha256-fgvvqiQnuESpAvq70G6K8/tFG47QduG12rloufS4Xg8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling==1.32.0" "hatchling"
+  '';
+
   pythonRelaxDeps = [ "paramiko" ];
 
   build-system = with python3.pkgs; [
@@ -30,18 +35,26 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   dependencies =
     with python3.pkgs;
     [
+      aiohttp
       appimage
       argcomplete
       colored
+      lxml
+      markdown
       packaging
       paramiko
+      protobuf
+      psrpcore
+      pyte
+      python-json-logger
       pytz
       pyyaml
-      python-json-logger
+      requests
       rich
-      tkinter
       setuptools
       sshpubkeys
+      textual
+      tkinter
       wrapt
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ setuptools ];
