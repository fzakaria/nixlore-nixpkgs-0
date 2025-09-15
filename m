From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.jsaddle-warp: fix on firefox
Date: Mon, 15 Sep 2025 21:56:46 +0000
Message-ID: <443275.patch.9da28b42290b@nixpkgs.nixlore.dev>
In-Reply-To: <443275@nixpkgs.nixlore.dev>
References: <443275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443275/commits/9da28b42290bbb4848b36f35ef17a2529c8662e3
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 73c1e8bd8e2b..34cabfcd0097 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1766,6 +1766,20 @@ with haskellLib;
     unmarkBroken
   ];
 
+  # https://github.com/ghcjs/jsaddle/pull/160/
+  jsaddle = appendPatch (fetchpatch {
+    name = "fix-on-firefox.patch";
+    url = "https://github.com/ghcjs/jsaddle/commit/71ef7f0cbc60a380ba0dc299e758c8f90cc4b526.patch";
+    relative = "jsaddle";
+    sha256 = "sha256-IBOX74r+lyywVWp0ZucoseeevFrGiInkq7V6RoWADNU=";
+  }) super.jsaddle;
+  jsaddle-warp = appendPatch (fetchpatch {
+    name = "fix-on-firefox.patch";
+    url = "https://github.com/ghcjs/jsaddle/commit/71ef7f0cbc60a380ba0dc299e758c8f90cc4b526.patch";
+    relative = "jsaddle-warp";
+    sha256 = "sha256-jYEUOkP4Kv3yBjo3SbN7sruV+T5R5XWbRFcCUAa6HvE=";
+  }) super.jsaddle-warp;
+
   # https://github.com/ghcjs/jsaddle/issues/151
   jsaddle-webkit2gtk =
     overrideCabal
