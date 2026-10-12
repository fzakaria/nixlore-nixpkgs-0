From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lice: fix build
Date: Mon, 12 Oct 2026 19:20:10 +0000
Message-ID: <573322.patch.0f897e6af75c@nixpkgs.nixlore.dev>
In-Reply-To: <573322@nixpkgs.nixlore.dev>
References: <573322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573322/commits/0f897e6af75cf9c99aa921a6930cc6a355f0914a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lice imports pkg_resources, which was removed from setuptools. Depend on
pkg-resources-backport instead.

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/li/lice/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lice/package.nix b/pkgs/by-name/li/lice/package.nix
index 70cab7d98f00..c0ca8089eb08 100644
--- a/pkgs/by-name/li/lice/package.nix
+++ b/pkgs/by-name/li/lice/package.nix
@@ -17,7 +17,8 @@ python3Packages.buildPythonPackage rec {
 
   build-system = [ python3Packages.setuptools ];
 
-  dependencies = [ python3Packages.setuptools ]; # pkg_resources
+  # pkg_resources was removed from setuptools
+  dependencies = [ python3Packages.pkg-resources-backport ];
 
   nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
