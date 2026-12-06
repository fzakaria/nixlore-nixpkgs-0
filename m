From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.uploadserver: fix darwin tests
Date: Sun, 06 Dec 2026 08:18:09 +0000
Message-ID: <598247.patch.f2f108c9f733@nixpkgs.nixlore.dev>
In-Reply-To: <598247@nixpkgs.nixlore.dev>
References: <598247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598247/commits/f2f108c9f73384baebb9cd2c181f5337cdb41e37
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uploadserver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/uploadserver/default.nix b/pkgs/development/python-modules/uploadserver/default.nix
index 919ea134f3ad..6207a05c57ae 100644
--- a/pkgs/development/python-modules/uploadserver/default.nix
+++ b/pkgs/development/python-modules/uploadserver/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage (finalAttrs: {
     curl
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   env.VERBOSE = 0;
   env.PROTOCOL = "HTTP";
   enabledTestPaths = [ "test.py" ];
