From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite-web: mark as broken
Date: Sat, 16 May 2026 11:09:54 +0000
Message-ID: <520862.patch.eb94f50f200f@nixpkgs.nixlore.dev>
In-Reply-To: <520862@nixpkgs.nixlore.dev>
References: <520862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520862/commits/eb94f50f200f25ea59a872d9e128d302559be1a1
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken since 2025-12-31 https://hydra.nixos.org/build/317815011

pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'
---
 pkgs/development/python-modules/graphite-web/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index 05c0c0d745e8..0e92fd78e0eb 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -121,6 +121,8 @@ buildPythonPackage {
   };
 
   meta = {
+    # pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'
+    broken = true;
     description = "Enterprise scalable realtime graphing";
     homepage = "http://graphiteapp.org/";
     license = lib.licenses.asl20;
