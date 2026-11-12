From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: disable broken tests on Darwin
Date: Thu, 12 Nov 2026 18:17:55 +0000
Message-ID: <587299.patch.c7555748eecd@nixpkgs.nixlore.dev>
In-Reply-To: <587299@nixpkgs.nixlore.dev>
References: <587299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587299/commits/c7555748eecd4d8088bbdc0ae4233a97991caa1c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffoscope/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 5c86be4b1f30..cbf392e73236 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -328,6 +328,8 @@ python.pkgs.buildPythonApplication rec {
     "tests/comparators/test_macho.py"
     # OSError: AF_UNIX path too long
     "tests/comparators/test_sockets.py"
+    # Attempts a recursive call to pytestCheckHook
+    "tests/comparators/test_rpm.py"
   ];
 
   passthru = {
