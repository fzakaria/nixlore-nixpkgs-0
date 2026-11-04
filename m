From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libressl_4_4: init at 4.4.0
Date: Wed, 04 Nov 2026 22:25:54 +0000
Message-ID: <583345.patch.13e6cdc2cbc9@nixpkgs.nixlore.dev>
In-Reply-To: <583345@nixpkgs.nixlore.dev>
References: <583345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583345/commits/13e6cdc2cbc9c0e1d13a424c6bb2e62f72da0ab1
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libressl/default.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix      | 1 +
 2 files changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 1e654c76d2a1..1f9cbcaef1c1 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -179,4 +179,12 @@ in
       tls-default-ca-patch
     ];
   };
+
+  # 4.4 was released October 2026 and will become unsupported on October 20,
+  # 2027, one year after the release of OpenBSD 8.0.
+  libressl_4_4 = generic {
+    version = "4.4.0";
+    hash = "sha256-fQJSKtUHC5rbMuslPsq84YEYSjdQz2WrrAZ17pCGh8E=";
+    patches = [ ];
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcc1dd908804..95ffeaca9d9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6078,6 +6078,7 @@ with pkgs;
   inherit (callPackages ../by-name/li/libressl { })
     libressl_4_2
     libressl_4_3
+    libressl_4_4
     ;
 
   openssl = openssl_3_5;
