From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gunicorn: fix build on sandboxed Darwin
Date: Wed, 21 Oct 2026 05:36:02 +0000
Message-ID: <576695.patch.70eaa94a681a@nixpkgs.nixlore.dev>
In-Reply-To: <576695@nixpkgs.nixlore.dev>
References: <576695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576695/commits/70eaa94a681a3532beb3f722cf65bcfb47fb60bb
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests require local network access:
https://gist.github.com/al3xtjames/b8b115c4b92e21842b081f04c9702eab
---
 pkgs/development/python-modules/gunicorn/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gunicorn/default.nix b/pkgs/development/python-modules/gunicorn/default.nix
index 5d283ad955bc..007d2ea1ae8b 100644
--- a/pkgs/development/python-modules/gunicorn/default.nix
+++ b/pkgs/development/python-modules/gunicorn/default.nix
@@ -64,6 +64,8 @@ buildPythonPackage rec {
     "tests/test_control_socket_integration.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "WSGI HTTP Server for UNIX, fast clients and sleepy applications";
     homepage = "https://github.com/benoitc/gunicorn";
