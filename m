From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.vbuild: relax pscript
Date: Thu, 28 Aug 2025 07:05:15 +0000
Message-ID: <437814.patch.08456a5f9638@nixpkgs.nixlore.dev>
In-Reply-To: <437814@nixpkgs.nixlore.dev>
References: <437814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437814/commits/08456a5f9638e9f7f2a817b98e79370c88f689c3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vbuild/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vbuild/default.nix b/pkgs/development/python-modules/vbuild/default.nix
index e54f584ad896..a491abb0bfd1 100644
--- a/pkgs/development/python-modules/vbuild/default.nix
+++ b/pkgs/development/python-modules/vbuild/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage rec {
       --replace-fail 'build-backend = "poetry.masonry.api"' 'build-backend = "poetry.core.masonry.api"'
   '';
 
+  pythonRelaxDeps = [ "pscript" ];
+
   build-system = [ poetry-core ];
 
   dependencies = [ pscript ];
