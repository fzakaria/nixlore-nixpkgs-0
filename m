From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] perlPackages.TestTimer: init at 2.12
Date: Tue, 17 Nov 2026 12:02:08 +0000
Message-ID: <589485.patch.675d64176ba5@nixpkgs.nixlore.dev>
In-Reply-To: <589485@nixpkgs.nixlore.dev>
References: <589485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589485/commits/675d64176ba557d99d4df22c902d009e3150361e
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
(cherry picked from commit 26efa8f0b38a3574f73f6a18e373400b15c4cd87)
---
 pkgs/top-level/perl-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 720723fe2625..e90f48a71f6a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -35790,6 +35790,22 @@ with self;
     };
   };
 
+  TestTimer = buildPerlModule {
+    pname = "Test-Timer";
+    version = "2.12";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JO/JONASBN/Test-Timer-2.12.tar.gz";
+      hash = "sha256-6xtcGZeTzBxZGj0f5dFcFv2lOXVbptXdITjVY4gh8vw=";
+    };
+    buildInputs = [ TestFatal ];
+    propagatedBuildInputs = [ Error ];
+    meta = {
+      description = "Test module to test/assert response times";
+      homepage = "https://jonasbn.github.io/perl-test-timer/";
+      license = lib.licenses.artistic2;
+    };
+  };
+
   TestToolbox = buildPerlModule {
     pname = "Test-Toolbox";
     version = "0.4";
