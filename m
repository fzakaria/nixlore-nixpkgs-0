From: "Marin" <git@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] age-plugin-tpm: fix version
Date: Mon, 26 Jan 2026 17:11:13 +0000
Message-ID: <484081.patch.c3266010f87a@nixpkgs.nixlore.dev>
In-Reply-To: <484081@nixpkgs.nixlore.dev>
References: <484081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484081/commits/c3266010f87a52a20ad99492524e5adbc8ffe9b0
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

age-plugin-tpm v1.0.1 added --version cli flag.
Currently, version is reported as `dev` in nixkpgs.
This fixes it and reports 1.0.1.
---
 pkgs/by-name/ag/age-plugin-tpm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
index 061ad37c157e..54a2a8ad6cc8 100644
--- a/pkgs/by-name/ag/age-plugin-tpm/package.nix
+++ b/pkgs/by-name/ag/age-plugin-tpm/package.nix
@@ -36,6 +36,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
+    "-X main.version=${version}"
   ];
 
   passthru.tests = {
