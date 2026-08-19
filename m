From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: skip inconsistent tests
Date: Wed, 19 Aug 2026 23:51:00 +0000
Message-ID: <554524.patch.a90d871addce@nixpkgs.nixlore.dev>
In-Reply-To: <554524@nixpkgs.nixlore.dev>
References: <554524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554524/commits/a90d871addce798799708761057a93feaad67a21
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See for example https://github.com/Kozea/Radicale/blob/e2ce45c5daca9578f1851b08b4938e39b7afd832/radicale/tests/test_base.py#L951

These will *usually* succeed, but if the drives are slow enough they
sometimes fail.
---
 pkgs/by-name/ra/radicale/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index 77cb57c9d802..ceb845363b49 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -41,6 +41,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     waitress
   ];
 
+  # skip tests which try to measure how long something takes; makes the build fail sometimes
+  disabledTests = [ "delay" ];
+
   passthru.tests = {
     inherit (nixosTests) radicale;
   };
