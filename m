From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-compat: fix src hash
Date: Tue, 30 Dec 2025 20:29:19 +0000
Message-ID: <475398.patch.54d3e27c1f04@nixpkgs.nixlore.dev>
In-Reply-To: <475398@nixpkgs.nixlore.dev>
References: <475398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475398/commits/54d3e27c1f04066b683efb6ca94041996b1453c0
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-nn0NKX6rqNKrSZd+p/oq/LmESAgvTkSOA08wq1xLY2I= -> sha256-zvyGfD2iU/1a1AYi+Srscg92pc6ZSJpJ0TGKwjw+X24=
---
 pkgs/development/python-modules/ansible-compat/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index de2a7f1f76f5..ec944f0d9c1e 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -30,7 +30,11 @@ buildPythonPackage rec {
     owner = "ansible";
     repo = "ansible-compat";
     tag = "v${version}";
-    hash = "sha256-nn0NKX6rqNKrSZd+p/oq/LmESAgvTkSOA08wq1xLY2I=";
+    # this resulted in a mismatched hash, so remove it
+    postFetch = ''
+      rm -f $out/.git_archival.txt
+    '';
+    hash = "sha256-qknFdICK+gtFmlRPL7AzIwGDOpMxmX6DzMsIsPC6JY8=";
   };
 
   build-system = [
