From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] julia_110{, -bin}: mark as insecure
Date: Tue, 27 Oct 2026 07:41:29 +0000
Message-ID: <579571.patch.f239a0d09923@nixpkgs.nixlore.dev>
In-Reply-To: <579571@nixpkgs.nixlore.dev>
References: <579571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579571/commits/f239a0d09923873afa2cfe1f018c8b8387f12f9b
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although Julia 1.10 is an active upstream LTS release, it vendors
outdated security dependencies with known CVEs (MbedTLS 2.28.10, curl
8.4.0 in 1.10.12, curl 8.7.1 in 1.10.13) that cannot be updated
without breaking ABI.

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/development/compilers/julia/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 9fbcb4b90048..78ca631afe6d 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -24,6 +24,9 @@ in
   julia_110-bin = wrapJulia (
     callPackage (import ./generic-bin.nix {
       version = "1.10.12";
+      knownVulnerabilities = [
+        "Julia 1.10 vendors outdated security dependencies (MbedTLS 2.28.10, curl 8.4.0 in Julia 1.10.12, curl 8.7.1 in Julia 1.10.13). See https://julialang.org/downloads/."
+      ];
       sha256 = {
         x86_64-linux = "03dw4zykf09wnzc7mm8yv6k8hfb2pv0f090db34gyxlx6kz0vidh";
         aarch64-linux = "18p5h0h00320rfc3yhjgp9z4f5xfgpzimphpzqmn8jbhjqhpn9fc";
@@ -73,6 +76,9 @@ in
       (import ./generic.nix {
         version = "1.10.12";
         hash = "sha256-KIFenIPyMWflO9SnnAhea5VHrigIrLI0FatcVYqFzuw=";
+        knownVulnerabilities = [
+          "Julia 1.10 vendors outdated security dependencies (MbedTLS 2.28.10, curl 8.4.0 in Julia 1.10.12, curl 8.7.1 in Julia 1.10.13). See https://julialang.org/downloads/."
+        ];
         patches = [
           # Revert https://github.com/JuliaLang/julia/pull/55354
           # [build] Some improvements to the LLVM build system
