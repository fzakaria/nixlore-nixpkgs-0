From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atinout: fix build with C23 strchr
Date: Fri, 06 Nov 2026 11:41:56 +0000
Message-ID: <583981.patch.6de5715793fe@nixpkgs.nixlore.dev>
In-Reply-To: <583981@nixpkgs.nixlore.dev>
References: <583981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583981/commits/6de5715793fea935b1db81436627793ba70ecd13
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tr_lf_cr() takes a const char * but writes through the pointer that strchr
returns. glibc's strchr preserves const in C23, the default in current gcc,
so this is now an error under the Makefile's -Werror. Its only caller passes
a writable buffer, so drop the const.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/at/atinout/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/at/atinout/package.nix b/pkgs/by-name/at/atinout/package.nix
index e349edaf2658..2fd070a723f5 100644
--- a/pkgs/by-name/at/atinout/package.nix
+++ b/pkgs/by-name/at/atinout/package.nix
@@ -28,6 +28,12 @@ stdenv.mkDerivation {
     sha256 = "0bninv2bklz7ly140cxx8iyaqjlq809jjx6xqpimn34ghwsaxbpv";
   };
 
+  postPatch = ''
+    # it writes through the pointer, and glibc's C23 strchr keeps the const
+    substituteInPlace atinout.c \
+      --replace-fail "tr_lf_cr(const char *s)" "tr_lf_cr(char *s)"
+  '';
+
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
   installPhase = ''
