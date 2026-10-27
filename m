From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] julia_112{, -bin}: warn about upcoming removal
Date: Tue, 27 Oct 2026 07:41:28 +0000
Message-ID: <579571.patch.520bf5609706@nixpkgs.nixlore.dev>
In-Reply-To: <579571@nixpkgs.nixlore.dev>
References: <579571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579571/commits/520bf5609706ec3c9fab2fd824a12b568d923e2a
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia 1.12 has been superseded by 1.13 and receives infrequent updates.
Warn about its upcoming removal via meta.problems.removal.

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/development/compilers/julia/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index adc7304135ad..9fbcb4b90048 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -47,6 +47,10 @@ in
   julia_112-bin = wrapJulia (
     callPackage (import ./generic-bin.nix {
       version = "1.12.7";
+      extraMeta.problems.removal = {
+        message = "Julia 1.12 has been superseded by 1.13 and receives infrequent updates. See https://julialang.org/downloads/.";
+        urls = [ "https://julialang.org/downloads/" ];
+      };
       sha256 = {
         x86_64-linux = "1s39x8l6rgp6jw3b4bj3phaszm5h77g7rrhd4lslililcrvrwzjf";
         aarch64-linux = "1whyfcdf7bncz2n1ixxzf3h30slildgfx8a06a401wy74jsw0hwj";
@@ -120,6 +124,10 @@ in
       (import ./generic.nix {
         version = "1.12.7";
         hash = "sha256-XH2Ft3HeMYXuyp+8LmFz2Lz2109oQYYiqenEOtdSr1E=";
+        extraMeta.problems.removal = {
+          message = "Julia 1.12 has been superseded by 1.13 and receives infrequent updates. See https://julialang.org/downloads/.";
+          urls = [ "https://julialang.org/downloads/" ];
+        };
         patches = [
           # stackwalk: derive glibc longjmp pointer mangling
           # https://github.com/JuliaLang/julia/pull/62777
