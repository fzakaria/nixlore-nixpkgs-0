From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] das_watchdog: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:17:39 +0000
Message-ID: <600695.patch.f359ba369887@nixpkgs.nixlore.dev>
In-Reply-To: <600695@nixpkgs.nixlore.dev>
References: <600695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600695/commits/f359ba3698878bdf321b28f0082b22b1de02e4cc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/das_watchdog/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/das_watchdog/package.nix b/pkgs/by-name/da/das_watchdog/package.nix
index 14d2545a5adf..95d0ac85a94e 100644
--- a/pkgs/by-name/da/das_watchdog/package.nix
+++ b/pkgs/by-name/da/das_watchdog/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   libgtop,
   xmessage,
-  which,
   pkg-config,
 }:
 
@@ -19,11 +18,18 @@ stdenv.mkDerivation {
     sha256 = "sha256-eacUn/gYCEHtHdQf3lBPYvY3kfN3Bik7AolAPpbbwQs=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'which xmessage' 'echo ${lib.getExe xmessage}'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libgtop
     xmessage
-    which
   ];
 
   installPhase = ''
