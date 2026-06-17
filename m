From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] turnstone: clean up pytest markers and empty disabledTests
Date: Wed, 17 Jun 2026 10:04:27 +0000
Message-ID: <532604.patch.03bffc94a510@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/03bffc94a510a4d75e1a483dc4b6e1c7c20f77b7
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turnstone/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/tu/turnstone/package.nix b/pkgs/by-name/tu/turnstone/package.nix
index 1fccb68673ff..fc0e203d2638 100644
--- a/pkgs/by-name/tu/turnstone/package.nix
+++ b/pkgs/by-name/tu/turnstone/package.nix
@@ -77,17 +77,11 @@ python3Packages.buildPythonApplication rec {
   disabledTestMarks = [
     "live"
     "e2e_recovery"
-    "allow_thread_leak"
-    "allow_lease_outside_slot"
   ];
 
   # Python 3.14 on Darwin crashes in libffi trampoline table allocation for ctypes/pypdfium2
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  disabledTests = [
-    # Requires external network / live services
-  ];
-
   pythonImportsCheck = [
     "turnstone"
   ];
