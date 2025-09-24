From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.primp: fix boringssl
Date: Wed, 24 Sep 2025 14:58:33 +0000
Message-ID: <445812.patch.09ee233a751b@nixpkgs.nixlore.dev>
In-Reply-To: <445812@nixpkgs.nixlore.dev>
References: <445812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445812/commits/09ee233a751b27b370771f67f2aab2dd771275b1
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primp/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index 4a38ff8c6951..0140719e10a3 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -55,6 +55,21 @@ let
       );
 
     vendorHash = "sha256-06MkjXl0DKFzIH/H+uT9kXsQdPq7qdZh2dlLW/YhJuk=";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $bin/bin $dev $out/lib
+
+      install -Dm755 tool/bssl -t $bin/bin
+      install -Dm644 ssl/libssl.a -t $out/lib
+      install -Dm644 crypto/libcrypto.a -t $out/lib
+      install -Dm644 decrepit/libdecrepit.a -t $out/lib
+
+      cp -r ../include $dev
+
+      runHook postInstall
+    '';
   });
   # boring-sys expects the static libraries in build/ instead of lib/
   boringssl-wrapper = runCommand "boringssl-wrapper" { } ''
