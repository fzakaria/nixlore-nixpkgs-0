From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] poco: apply patch for CVE-2025-6375 and another security fix
Date: Sat, 18 Oct 2025 11:15:19 +0000
Message-ID: <453195.patch.afca290b7260@nixpkgs.nixlore.dev>
In-Reply-To: <453195@nixpkgs.nixlore.dev>
References: <453195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453195/commits/afca290b7260f2051e46a39b5b96bc7fbb7df0e0
X-GitHub-Login: jprudent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not backported the upgrade to 1.14.2 #443831 since the
changelog mention a breaking change.

Not-cherry-picked-because: 1.14.2 changelog mention a breaking change
---
 pkgs/by-name/po/poco/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
index 2117341d5232..b5d1ac6e7583 100644
--- a/pkgs/by-name/po/poco/package.nix
+++ b/pkgs/by-name/po/poco/package.nix
@@ -67,6 +67,16 @@ stdenv.mkDerivation rec {
       url = "https://patch-diff.githubusercontent.com/raw/pocoproject/poco/pull/4879.patch";
       hash = "sha256-VFWuRuf0GPYFp43WKI8utl+agP+7a5biLg7m64EMnVo=";
     })
+    (fetchpatch {
+      name = "CVE-2025-6375.patch";
+      url = "https://github.com/pocoproject/poco/commit/6f2f85913c191ab9ddfb8fae781f5d66afccf3bf.patch";
+      hash = "sha256-lkwYidX79UFQMubSj/qmvxv91OGeVSAc5fDYUv5c0Iw=";
+    })
+    (fetchpatch {
+      name = "sec-fix-crash-NTLMCredentials-parseChallengeMessage.patch";
+      url = "https://github.com/pocoproject/poco/commit/da7fcba551a06c4f91a5e06ba983a6afc2480ae6.patch";
+      hash = "sha256-WYQ5MYHE2iBbstamWKmCQaZdK8DxeklEhCFH7mlHYiI=";
+    })
   ];
 
   postFixup = ''
