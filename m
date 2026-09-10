From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] julia-bin: add strictDeps = true and __structuredAttrs = true
Date: Thu, 10 Sep 2026 09:31:24 +0000
Message-ID: <561865.patch.2606fefd61fb@nixpkgs.nixlore.dev>
In-Reply-To: <561865@nixpkgs.nixlore.dev>
References: <561865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561865/commits/2606fefd61fbe49a14e56878a4b28293397a57c0
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required by CI for adding new julia_113-bin package
---
 pkgs/development/compilers/julia/generic-bin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
index b14b8001866b..6186ef9a913d 100644
--- a/pkgs/development/compilers/julia/generic-bin.nix
+++ b/pkgs/development/compilers/julia/generic-bin.nix
@@ -66,6 +66,9 @@ stdenv.mkDerivation {
 
   inherit version patches;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src =
     {
       x86_64-linux = fetchurl {
