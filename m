From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] julia_111{, -bin}: mark as insecure
Date: Tue, 27 Oct 2026 07:41:27 +0000
Message-ID: <579571.patch.67ac49d47bc0@nixpkgs.nixlore.dev>
In-Reply-To: <579571@nixpkgs.nixlore.dev>
References: <579571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579571/commits/67ac49d47bc08f56808d739df3773985d7d279e1
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia 1.11 is end-of-life and vendors outdated security dependencies
(MbedTLS 2.28.6 and curl 8.6.0).

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/development/compilers/julia/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 8f1ea7d741cc..adc7304135ad 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -34,6 +34,9 @@ in
   julia_111-bin = wrapJulia (
     callPackage (import ./generic-bin.nix {
       version = "1.11.9";
+      knownVulnerabilities = [
+        "Julia 1.11 is end-of-life and vendors outdated security dependencies (MbedTLS 2.28.6, curl 8.6.0). See https://julialang.org/downloads/."
+      ];
       sha256 = {
         x86_64-linux = "0dfy4wlrz6jbs7kd9r0bjk9d6sqgf4fakrxrnzwfl1bsdlsn6qxk";
         aarch64-linux = "0gk2zxkwz2yyg3im23jpgaxzixchyywm19nbh51szmniah31y1x2";
@@ -94,6 +97,9 @@ in
       (import ./generic.nix {
         version = "1.11.9";
         hash = "sha256-SX5jIfJfxQQfP2P5sCGtglFn+GZlOIyHgnQ3qrr8GSI=";
+        knownVulnerabilities = [
+          "Julia 1.11 is end-of-life and vendors outdated security dependencies (MbedTLS 2.28.6, curl 8.6.0). See https://julialang.org/downloads/."
+        ];
         patches = [
           # stackwalk: derive glibc longjmp pointer mangling
           # https://github.com/JuliaLang/julia/pull/62776
