From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: handle null replaceStdenv as identity
Date: Sun, 18 Jan 2026 19:25:42 +0000
Message-ID: <481399.patch.6c6d4daf7926@nixpkgs.nixlore.dev>
In-Reply-To: <481399@nixpkgs.nixlore.dev>
References: <481399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481399/commits/6c6d4daf79263066efae45467cb4a95021ad2bb8
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/custom/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
index c8f1bc66a06c..4520f0c9905a 100644
--- a/pkgs/stdenv/custom/default.nix
+++ b/pkgs/stdenv/custom/default.nix
@@ -31,7 +31,10 @@ bootStages
     stdenv =
       assert vanillaPackages.stdenv.hostPlatform == localSystem;
       assert vanillaPackages.stdenv.targetPlatform == localSystem;
-      config.replaceStdenv { pkgs = vanillaPackages; };
+      let
+        fn = config.replaceStdenv or null;
+      in
+      if fn == null then vanillaPackages.stdenv else fn { pkgs = vanillaPackages; };
   })
 
 ]
