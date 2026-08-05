From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] kolla: clean up failing tests
Date: Wed, 05 Aug 2026 14:08:21 +0000
Message-ID: <549548.patch.8e4df0cf2fb4@nixpkgs.nixlore.dev>
In-Reply-To: <549548@nixpkgs.nixlore.dev>
References: <549548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549548/commits/8e4df0cf2fb4395828bb14dd02baafeb32cf55c8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kolla/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
index 5322f07a6ebe..15c2de812bea 100644
--- a/pkgs/by-name/ko/kolla/package.nix
+++ b/pkgs/by-name/ko/kolla/package.nix
@@ -57,10 +57,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     bashate
   ];
 
-  # Tests output a few exceptions but still succeed
   checkPhase = ''
     runHook preCheck
-    stestr run -e <(echo "test_load_ok")
+    stestr run
     runHook postCheck
   '';
 
