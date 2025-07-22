From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rockcraft: ignore broken test
Date: Tue, 22 Jul 2025 09:52:57 +0000
Message-ID: <427404.patch.51df42e9c43d@nixpkgs.nixlore.dev>
In-Reply-To: <427404@nixpkgs.nixlore.dev>
References: <427404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427404/commits/51df42e9c43d99d8d07845908a4ca3ad19980cde
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're using a later version of craft-application
than expected, so a static assertion in the test
suite is no longer valid, but doesn't affect
actual operation.

Can be removed in a later version of rockcraft.
---
 pkgs/by-name/ro/rockcraft/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
index 3e88c80b4092..d6b3f1950dff 100644
--- a/pkgs/by-name/ro/rockcraft/package.nix
+++ b/pkgs/by-name/ro/rockcraft/package.nix
@@ -60,6 +60,11 @@ python3Packages.buildPythonApplication rec {
     "test_run_init_django"
     # Mock is broken for Unix FHS reasons.
     "test_run_pack_services"
+    # Later version of craft-application is being used, which adds an
+    # additional kind of file to be ignored, and invalidates a somewhat
+    # static assertion. Can be removed in a later version once rockcraft
+    # catches up with craft-application version.
+    "test_lifecycle_args"
   ];
 
   versionCheckProgramArg = "--version";
