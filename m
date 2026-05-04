From: "Bad3r" <25513724+Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.wfuzz: set meta.mainProgram
Date: Mon, 04 May 2026 13:08:43 +0000
Message-ID: <516508.patch.0135f5402375@nixpkgs.nixlore.dev>
In-Reply-To: <516508@nixpkgs.nixlore.dev>
References: <516508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516508/commits/0135f5402375fbb348f857805f0ceb10f40a6bf5
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package installs four console scripts (wfuzz, wfpayload, wfencode,
wxfuzz) and is exposed at the top level via toPythonApplication, so
lib.getExe and `nix run` need an explicit primary binary to avoid the
default-pname fallback warning.
---
 pkgs/development/python-modules/wfuzz/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index 058836e43726..5df717c8b4da 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -85,5 +85,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://wfuzz.readthedocs.io";
     license = with lib.licenses; [ gpl2Only ];
     maintainers = with lib.maintainers; [ pamplemousse ];
+    mainProgram = "wfuzz";
   };
 })
