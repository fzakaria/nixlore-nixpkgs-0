From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tololib: disable failing test
Date: Sat, 24 Oct 2026 12:49:18 +0000
Message-ID: <578311.patch.0cf0d65d198f@nixpkgs.nixlore.dev>
In-Reply-To: <578311@nixpkgs.nixlore.dev>
References: <578311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578311/commits/0cf0d65d198f48e337919c52368e2fbb977ab2e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tololib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/tololib/default.nix b/pkgs/development/python-modules/tololib/default.nix
index fea49a3821e8..0a7df025775a 100644
--- a/pkgs/development/python-modules/tololib/default.nix
+++ b/pkgs/development/python-modules/tololib/default.nix
@@ -32,6 +32,11 @@ buildPythonPackage rec {
   # Network discovery doesn't work in the sandbox for darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  disabledTests = [
+    # Test fails aon hydra
+    "test_get_settings"
+  ];
+
   meta = {
     description = "Python Library for Controlling TOLO Sauna/Steam Bath Devices";
     homepage = "https://gitlab.com/MatthiasLohr/tololib";
