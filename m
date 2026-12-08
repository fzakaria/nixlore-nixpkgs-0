From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.zuhttp: fix build
Date: Tue, 08 Dec 2026 09:41:03 +0000
Message-ID: <599140.patch.95e5aa239b12@nixpkgs.nixlore.dev>
In-Reply-To: <599140@nixpkgs.nixlore.dev>
References: <599140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599140/commits/95e5aa239b12e55eb95557ddbcb7f6499ad2d9d7
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..1f37a2eea86e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1152,6 +1152,7 @@ let
       cargo
       rustc
     ];
+    zuhttp = [ pkgs.pkg-config ];
     # keep-sorted end
   };
 
@@ -1985,6 +1986,10 @@ let
       ++ lib.optionals stdenv.hostPlatform.isDarwin [ xz ];
     yyjsonr = [ pkgs.zlib ];
     zlib = [ pkgs.zlib ];
+    zuhttp = with pkgs; [
+      openssl
+      zlib
+    ];
     # keep-sorted end
   };
 
