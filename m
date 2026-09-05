From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mmex: add upstream patch for appstream 1.2
Date: Sat, 05 Sep 2026 16:43:59 +0000
Message-ID: <560255.patch.a302d0e63240@nixpkgs.nixlore.dev>
In-Reply-To: <560255@nixpkgs.nixlore.dev>
References: <560255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560255/commits/a302d0e6324024203f5dc25c7fc17b6c2fcc7226
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmex/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mm/mmex/package.nix b/pkgs/by-name/mm/mmex/package.nix
index eef5198f537b..87b6db88dd29 100644
--- a/pkgs/by-name/mm/mmex/package.nix
+++ b/pkgs/by-name/mm/mmex/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   appstream,
   cmake,
   gettext,
@@ -33,6 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-DE235wSfq20X3qh2L0KfFLk/54CW6l4Qn1K5r9nePQg=";
   };
 
+  patches = [
+    # https://github.com/moneymanagerex/moneymanagerex/pull/8534
+    (fetchpatch {
+      name = "appstream-1.2-compat.patch";
+      url = "https://github.com/moneymanagerex/moneymanagerex/commit/7835f3d532b53c1e8d87d0a71fceada9975ede65.patch";
+      hash = "sha256-S3bMo247euH+7pZlpNpNIzniQXHbBviNVOrjuyalJ/Y=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace src/dbwrapper.cpp src/model/Model_Report.cpp \
       --replace-fail "sqlite3mc_amalgamation.h" "sqlite3.h"
