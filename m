From: "kaikundrat" <340632580+kaikundrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdfmm: add pt-BR translation and backport fixes
Date: Mon, 30 Nov 2026 19:50:21 +0000
Message-ID: <595760.patch.2118844bee0b@nixpkgs.nixlore.dev>
In-Reply-To: <595760@nixpkgs.nixlore.dev>
References: <595760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595760/commits/2118844bee0bf99639cd69e1de32051e3688999b
X-GitHub-Login: kaikundrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-6)
---
 pkgs/by-name/pd/pdfmm/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/pd/pdfmm/package.nix b/pkgs/by-name/pd/pdfmm/package.nix
index a97caa3456b5..102709046dba 100644
--- a/pkgs/by-name/pd/pdfmm/package.nix
+++ b/pkgs/by-name/pd/pdfmm/package.nix
@@ -2,6 +2,7 @@
   bash,
   coreutils,
   fetchFromGitHub,
+  fetchpatch2,
   ghostscript,
   locale,
   zenity,
@@ -21,6 +22,19 @@ resholve.mkDerivation (finalAttrs: {
     hash = "sha256-DX/czFumKN8flrYMf1wXZRFj09rDBJtzQkHZSglghUY=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "fix-empty-args.patch";
+      url = "https://github.com/jpfleury/pdfmm/commit/31936e4c689ba1e10e0881f1c89bd9b201dfcf04.patch?full_index=1";
+      hash = "sha256-iXEbn70X8Q7LDLeMbRAXSG3PlWSQhZS58ozDfsw0WLQ=";
+    })
+    (fetchpatch2 {
+      name = "add-brazilian-portuguese.patch";
+      url = "https://github.com/jpfleury/pdfmm/commit/21cdc2167b3cd9e214d392a0f353391d19c83a71.patch?full_index=1";
+      hash = "sha256-VuSdyNYul8fewI4F2pjsYn7S0p93MYioSfXbxevVZXY=";
+    })
+  ];
+
   dontBuild = true;
 
   installPhase = ''
