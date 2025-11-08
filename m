From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiolimiter: fix build
Date: Sat, 08 Nov 2025 04:58:21 +0000
Message-ID: <459661.patch.1530a2b5545d@nixpkgs.nixlore.dev>
In-Reply-To: <459661@nixpkgs.nixlore.dev>
References: <459661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459661/commits/1530a2b5545d7f0994919eb31a8f76b4fb4c6524
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiolimiter/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/aiolimiter/default.nix b/pkgs/development/python-modules/aiolimiter/default.nix
index a76d3a3ec8d8..ecd905a39e6b 100644
--- a/pkgs/development/python-modules/aiolimiter/default.nix
+++ b/pkgs/development/python-modules/aiolimiter/default.nix
@@ -25,6 +25,14 @@ buildPythonPackage rec {
     hash = "sha256-wgHR0GzaPXlhL4ErklFqmWNFO49dvd5X5MgyYHVH4Eo=";
   };
 
+  # ERROR: '"session"' is not a valid asyncio_default_fixture_loop_scope. Valid scopes are: function, class, module, package, session.
+  # Post 1.2.1, the project switched from tox and is no longer affected, hence fixed in nixpkgs only.
+  postPatch = ''
+    substituteInPlace tox.ini --replace-fail \
+      'asyncio_default_fixture_loop_scope = "session"' \
+      'asyncio_default_fixture_loop_scope = session'
+  '';
+
   nativeBuildInputs = [ poetry-core ];
 
   propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
