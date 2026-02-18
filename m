From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icu56: init at 56.1
Date: Wed, 18 Feb 2026 17:48:26 +0000
Message-ID: <491823.patch.12e3d2cad3a7@nixpkgs.nixlore.dev>
In-Reply-To: <491823@nixpkgs.nixlore.dev>
References: <491823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491823/commits/12e3d2cad3a7f3ab4fb7cd51c5d1e2c244d8c88f
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/icu/default.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix            | 1 +
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/icu/default.nix b/pkgs/development/libraries/icu/default.nix
index 03194c9310fc..a68d072257a0 100644
--- a/pkgs/development/libraries/icu/default.nix
+++ b/pkgs/development/libraries/icu/default.nix
@@ -87,4 +87,13 @@ in
     version = "60.2";
     hash = "sha256-8HPqjzW5JtcLsz5ld1CKpkKosxaoA/Eb4grzhIEdtBg=";
   };
+  icu56 =
+    (make-icu {
+      version = "56.1";
+      hash = "sha256-OmTpEFxzTc9jHAs+1gQEUxvObA9aZL/hpkAqTMIxSBY=";
+    }).overrideAttrs
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+      };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40b8b3c09319..cd94261b8b3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5900,6 +5900,7 @@ with pkgs;
 
   icu-versions = callPackages ../development/libraries/icu { };
   inherit (icu-versions)
+    icu56
     icu60
     icu63
     icu64
