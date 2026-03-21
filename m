From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntpd-rs: fix build on darwin
Date: Sat, 21 Mar 2026 17:38:28 +0000
Message-ID: <502002.patch.552027d0ae6e@nixpkgs.nixlore.dev>
In-Reply-To: <502002@nixpkgs.nixlore.dev>
References: <502002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502002/commits/552027d0ae6e28830cfecfd41b537b8e4640684e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cfc52594765377d4eabc74dfd403602471557cdd)
---
 pkgs/by-name/nt/ntpd-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
index 29cd663a8f8f..2560299f0e4b 100644
--- a/pkgs/by-name/nt/ntpd-rs/package.nix
+++ b/pkgs/by-name/nt/ntpd-rs/package.nix
@@ -29,6 +29,8 @@ rustPlatform.buildRustPackage rec {
     installShellFiles
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   # These fail based on timestamp issues with bundled certificates
   # See https://github.com/NixOS/nixpkgs/issues/497682 & https://github.com/pendulum-project/ntpd-rs/pull/2133
   checkFlags = [
