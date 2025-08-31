From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpaw: mark as broken on aarch64-darwin
Date: Sun, 31 Aug 2025 19:51:05 +0000
Message-ID: <438998.patch.8ff9c3c80bbe@nixpkgs.nixlore.dev>
In-Reply-To: <438998@nixpkgs.nixlore.dev>
References: <438998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438998/commits/8ff9c3c80bbe64b363578cc8a520451586773bcb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hasn't built since at least the start of 2024
---
 pkgs/development/python-modules/gpaw/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/gpaw/default.nix b/pkgs/development/python-modules/gpaw/default.nix
index d421dee6f0e9..29ff85ce034e 100644
--- a/pkgs/development/python-modules/gpaw/default.nix
+++ b/pkgs/development/python-modules/gpaw/default.nix
@@ -143,6 +143,9 @@ buildPythonPackage rec {
     homepage = "https://wiki.fysik.dtu.dk/gpaw/index.html";
     license = licenses.gpl3Only;
     platforms = platforms.unix;
+    badPlatforms = [
+      "aarch64-darwin" # linker failure
+    ];
     maintainers = [ maintainers.sheepforce ];
   };
 }
