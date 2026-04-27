From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fanficfare: add pillow for image resizing
Date: Mon, 27 Apr 2026 18:24:49 +0000
Message-ID: <514129.patch.80525f28242c@nixpkgs.nixlore.dev>
In-Reply-To: <514129@nixpkgs.nixlore.dev>
References: <514129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514129/commits/80525f28242c834049c264ebcedde8bcfa26468c
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without Pillow, fanficfare prompts on every run with "include_images
enabled, but PIL/Pillow (Python Image Library) isn't found. Images will
be included full size in original format. Continue? (y/n)" and falls
back to embedding original-resolution images, which inflates EPUB size.
Adding pillow to propagatedBuildInputs silences the prompt and enables
the intended image-resizing path.
---
 pkgs/by-name/fa/fanficfare/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fa/fanficfare/package.nix b/pkgs/by-name/fa/fanficfare/package.nix
index a6326c62baaf..d0a95a54cc6a 100644
--- a/pkgs/by-name/fa/fanficfare/package.nix
+++ b/pkgs/by-name/fa/fanficfare/package.nix
@@ -25,6 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     cloudscraper
     html5lib
     html2text
+    pillow
     requests
     requests-file
     urllib3
