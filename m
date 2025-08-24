From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] frigate: only works with full protobuf and not protobuf-lite
Date: Sun, 24 Aug 2025 21:11:57 +0000
Message-ID: <436579.patch.ededda6875ca@nixpkgs.nixlore.dev>
In-Reply-To: <436579@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579/commits/ededda6875cadf59433e397df5644a80558524e4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 1fea83763ece..2c40adfc6276 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -10,7 +10,6 @@
   frigate,
   nixosTests,
   fetchpatch,
-  protobuf_21,
 }:
 
 let
@@ -41,7 +40,7 @@ let
       });
       onnxruntime = super.onnxruntime.override (old: {
         onnxruntime = old.onnxruntime.override (old: {
-          protobuf = protobuf_21;
+          withFullProtobuf = true;
         });
       });
     };
