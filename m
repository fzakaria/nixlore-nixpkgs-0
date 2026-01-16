From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ansible-pylibssh: remove unnecessary patching
Date: Fri, 16 Jan 2026 18:49:08 +0000
Message-ID: <480782.patch.9b6bd8036273@nixpkgs.nixlore.dev>
In-Reply-To: <480782@nixpkgs.nixlore.dev>
References: <480782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480782/commits/9b6bd8036273c338d78a1e69e4f3a38cb288e746
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-pylibssh/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-pylibssh/default.nix b/pkgs/development/python-modules/ansible-pylibssh/default.nix
index 46836601965e..9f8cda72a65c 100644
--- a/pkgs/development/python-modules/ansible-pylibssh/default.nix
+++ b/pkgs/development/python-modules/ansible-pylibssh/default.nix
@@ -21,11 +21,6 @@ buildPythonPackage rec {
     hash = "sha256-dT5XDc3OtquONi6RzA1Zk77ryT0oe4gXjbVVCfZCOrU=";
   };
 
-  # Remove after https://github.com/ansible/pylibssh/pull/502 is merged
-  postPatch = ''
-    sed -i "/setuptools_scm_git_archive/d" pyproject.toml
-  '';
-
   build-system = [
     cython
     expandvars
