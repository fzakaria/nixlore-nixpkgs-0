From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyagrum: init at 3.3.2
Date: Wed, 18 Nov 2026 07:06:48 +0000
Message-ID: <589780.patch.17f68d16900d@nixpkgs.nixlore.dev>
In-Reply-To: <589780@nixpkgs.nixlore.dev>
References: <589780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589780/commits/17f68d16900d4947be819555e382ed1a2eaffa28
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/top-level/python-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 027c287a0eb9..3b71eb1a93d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14694,6 +14694,13 @@ self: super: with self; {
 
   pyaftership = callPackage ../development/python-modules/pyaftership { };
 
+  pyagrum = toPythonModule (
+    pkgs.agrum.override {
+      python3Packages = self;
+      pythonSupport = true;
+    }
+  );
+
   pyahocorasick = callPackage ../development/python-modules/pyahocorasick { };
 
   pyairnow = callPackage ../development/python-modules/pyairnow { };
