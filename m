From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factor: use makeBinaryWrapper
Date: Thu, 04 Jun 2026 09:12:01 +0000
Message-ID: <527895.patch.e0006ff7f7fd@nixpkgs.nixlore.dev>
In-Reply-To: <527895@nixpkgs.nixlore.dev>
References: <527895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527895/commits/e0006ff7f7fdcbc8a396a22d132bc83cc10f259f
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No Bash overhead
---
 .../compilers/factor-lang/mk-factor-application.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
index eb2fad57c70a..2b694d68ecdd 100644
--- a/pkgs/development/compilers/factor-lang/mk-factor-application.nix
+++ b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   writeText,
-  makeWrapper,
+  makeBinaryWrapper,
   factor-lang,
   factor-no-gui,
   librsvg,
@@ -83,7 +83,7 @@ in
       wrapped-factor
       ;
     nativeBuildInputs = [
-      makeWrapper
+      makeBinaryWrapper
       (lib.hiPrio finalAttrs.wrapped-factor)
     ]
     ++ attrs.nativeBuildInputs or [ ];
