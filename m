From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] util-linux: avoid rebuild on non-musl for now
Date: Tue, 07 Apr 2026 03:44:59 +0000
Message-ID: <507470.patch.31fb6927a8a4@nixpkgs.nixlore.dev>
In-Reply-To: <507470@nixpkgs.nixlore.dev>
References: <507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507470/commits/31fb6927a8a4cd23acea91f918708c5a65a593cf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/util-linux/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 6c898b45f631..c543091bf426 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -59,7 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Fix compile of 2.42+ on Darwin.
     # https://lore.kernel.org/util-linux/CAEUYr6ZjVX1bd-xcBGtFN_ZYwQnXDYsw7d1-7sTpF2BbgfrR+g@mail.gmail.com/T/#u
     ./include-correct-struct-statfs-header.patch
-
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMusl [
     # Musl does not define AT_HANDLE_FID, hard-code it.
     # https://github.com/util-linux/util-linux/pull/4203
     ./fix-musl-nsenter.patch
