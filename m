From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libftdi1: fix build with swig 4.5
Date: Fri, 20 Nov 2026 22:35:30 +0000
Message-ID: <591048.patch.fd9935271d0f@nixpkgs.nixlore.dev>
In-Reply-To: <591048@nixpkgs.nixlore.dev>
References: <591048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591048/commits/fd9935271d0fbbd53dda8cad12e822da7cd15cb1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libftdi1/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
index e2bdd0c67888..2cab75c61f9c 100644
--- a/pkgs/by-name/li/libftdi1/package.nix
+++ b/pkgs/by-name/li/libftdi1/package.nix
@@ -39,6 +39,11 @@ stdenv.mkDerivation {
       url = "https://src.fedoraproject.org/rpms/libftdi/raw/9051ea9ea767eced58b69d855a5d700a5d4602cc/f/libftdi-1.5-swig-4.3.patch";
       hash = "sha256-X5tqiPewnyAyvLzR6s0VbNpZKLd0idtPGU4ro36CZHI=";
     })
+    (fetchpatch {
+      name = "libftdi-swig45.patch";
+      url = "https://src.fedoraproject.org/rpms/libftdi/raw/7a90b25c6115d7cfdd2ea317d6f3a3c8bcbdf58f/f/libftdi-swig45.patch";
+      hash = "sha256-gtciLyny80IdZ3YsXpkZcbKbs5TEnkXca5/s6E4TRBI=";
+    })
   ];
 
   strictDeps = true;
