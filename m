From: "Wu, Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagelfar: fix tclsh path
Date: Sun, 27 Sep 2026 16:56:14 +0000
Message-ID: <567561.patch.c4cb8a37a056@nixpkgs.nixlore.dev>
In-Reply-To: <567561@nixpkgs.nixlore.dev>
References: <567561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567561/commits/c4cb8a37a0564362fe874c3618598f6a6aa8788f
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nagelfar/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/na/nagelfar/package.nix b/pkgs/by-name/na/nagelfar/package.nix
index e898433a4469..caaa0867c394 100644
--- a/pkgs/by-name/na/nagelfar/package.nix
+++ b/pkgs/by-name/na/nagelfar/package.nix
@@ -25,6 +25,10 @@ tcl.mkTclDerivation (finalAttrs: {
     tk
   ];
 
+  postPatch = ''
+    substituteInPlace nagelfar.tcl --replace-fail "exec tclsh" "exec $TCLSH"
+  '';
+
   installPhase = ''
     runHook preInstall
 
