From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wg-access-server: pin nodejs_22
Date: Sat, 17 Jan 2026 16:06:37 +0000
Message-ID: <481072.patch.058bebd2d9a5@nixpkgs.nixlore.dev>
In-Reply-To: <481072@nixpkgs.nixlore.dev>
References: <481072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481072/commits/058bebd2d9a57e57a46dd11802783295e7b5b2d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4bd9c5cc52805643c46ad997e023eb2f8ac75230)
---
 pkgs/by-name/wg/wg-access-server/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
index 4c915fd9f310..0a0dc6bac438 100644
--- a/pkgs/by-name/wg/wg-access-server/package.nix
+++ b/pkgs/by-name/wg/wg-access-server/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   iptables,
   nixosTests,
+  nodejs_22,
 }:
 
 buildGoModule (finalAttrs: {
@@ -37,6 +38,8 @@ buildGoModule (finalAttrs: {
     inherit (finalAttrs) version src;
     pname = "wg-access-server-ui";
 
+    nodejs = nodejs_22;
+
     npmDepsHash = "sha256-04AkSDSKsr20Jbx5BJy36f8kWNlzzplu/xnoDTkU8OQ=";
 
     sourceRoot = "${finalAttrs.src.name}/website";
