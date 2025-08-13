From: "Andrew Pan" <a@tny.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] opencascade-occt_7_8_1: init
Date: Wed, 13 Aug 2025 00:57:29 +0000
Message-ID: <433247.patch.6a60f5a1c38e@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247/commits/6a60f5a1c38e00e2a111025eee340e288a8e3bb5
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5ba614c0639..e232971c61c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7281,6 +7281,17 @@ with pkgs;
     };
   };
 
+  opencascade-occt_7_8_1 = opencascade-occt.overrideAttrs {
+    pname = "opencascade-occt";
+    version = "7.8.1";
+    src = fetchFromGitHub {
+      owner = "Open-Cascade-SAS";
+      repo = "OCCT";
+      rev = "V7_8_1";
+      sha256 = "sha256-tg71cFx9HZ471T/3No9CeEHi8VSo0ZITIuNfTSNB2qU=";
+    };
+  };
+
   opencv4 = callPackage ../development/libraries/opencv/4.x.nix {
     pythonPackages = python3Packages;
     # TODO: LTO does not work.
