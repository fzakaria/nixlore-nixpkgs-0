From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haproxy: use aws-lc with OpenSSL shim
Date: Sat, 31 Oct 2026 21:26:39 +0000
Message-ID: <581545.patch.fa918613ad38@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545/commits/fa918613ad38c190efcf1382f136e1f0f29e953d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haproxy/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index e45638672ce1..bdbbb257585d 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -25,10 +25,15 @@ assert lib.assertOneOf "sslLibrary" sslLibrary [
 let
   sslPkgs = {
     inherit
-      aws-lc
       libressl
       openssl
       ;
+    aws-lc = aws-lc.override {
+      # HAProxy wants to link against -lssl and -lcrypto
+      withOpenSSLShim = true;
+      # HAProxy gets confused with symbol prefixing enabled
+      symbolPrefix = null;
+    };
   };
   sslPkg = sslPkgs.${sslLibrary};
 in
