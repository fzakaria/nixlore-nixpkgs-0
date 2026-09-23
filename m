From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.aio-pika: relax aiormq
Date: Wed, 23 Sep 2026 08:35:26 +0000
Message-ID: <566115.patch.eb0f1683901d@nixpkgs.nixlore.dev>
In-Reply-To: <566115@nixpkgs.nixlore.dev>
References: <566115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566115/commits/eb0f1683901d36f27b36b4d8de0b1f43d41739db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aio-pika/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index c795828767e3..49270719d255 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage rec {
       --replace-fail "uv_build>=0.9.26,<0.10.0" uv_build
   '';
 
+  pythonRelaxDeps = [ "aiormq" ];
+
   build-system = [ uv-build ];
 
   dependencies = [
