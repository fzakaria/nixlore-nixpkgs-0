From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libretranslate: mark as insecure
Date: Sat, 28 Nov 2026 17:49:06 +0000
Message-ID: <594654.patch.812c0f64cd65@nixpkgs.nixlore.dev>
In-Reply-To: <594654@nixpkgs.nixlore.dev>
References: <594654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594654/commits/812c0f64cd653b07e0df38dc8dd69dfeef4f20d3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2026-92803 applies and there are no upstream fixes.
---
 pkgs/development/python-modules/libretranslate/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
index 7e8f9af5e80a..43d5898b4b78 100644
--- a/pkgs/development/python-modules/libretranslate/default.nix
+++ b/pkgs/development/python-modules/libretranslate/default.nix
@@ -127,5 +127,8 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/LibreTranslate/LibreTranslate/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ misuzu ];
+    knownVulnerabilities = [
+      "CVE-2026-92803"
+    ];
   };
 })
