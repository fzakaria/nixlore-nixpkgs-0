From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia-bin: use cacert bundle instead of vendored CA bundle
Date: Thu, 22 Oct 2026 00:12:20 +0000
Message-ID: <577130.patch.96a7df638f97@nixpkgs.nixlore.dev>
In-Reply-To: <577130@nixpkgs.nixlore.dev>
References: <577130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577130/commits/96a7df638f9701a4cdf92eea4e7453809b315982
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/compilers/julia/generic-bin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
index 6186ef9a913d..5b2f3358c7b9 100644
--- a/pkgs/development/compilers/julia/generic-bin.nix
+++ b/pkgs/development/compilers/julia/generic-bin.nix
@@ -6,6 +6,7 @@
 
 {
   autoPatchelfHook,
+  cacert,
   fetchurl,
   lib,
   stdenv,
@@ -104,6 +105,8 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
     cp -r . $out
+    rm $out/share/julia/cert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/julia/cert.pem
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     # "$out/share" is intentionally omitted since it contains
