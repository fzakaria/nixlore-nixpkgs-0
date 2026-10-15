From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cosh: limit platform to Linux
Date: Thu, 15 Oct 2026 06:16:05 +0000
Message-ID: <574272.patch.e6882a99869c@nixpkgs.nixlore.dev>
In-Reply-To: <574272@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272/commits/e6882a99869c09cab5af03b12503d1b943883a5d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
index 7af8abcba2b3..a652efc2b1c9 100644
--- a/pkgs/by-name/co/cosh/package.nix
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -74,6 +74,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Concatenative command-line shell";
+    # VM’s parallelism requires epoll
+    platforms = lib.platforms.linux;
     mainProgram = "cosh";
     homepage = "https://github.com/tomhrr/cosh";
     license = lib.licenses.bsd3;
