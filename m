From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] iputils: set updateScript
Date: Sun, 11 Jan 2026 18:46:07 +0000
Message-ID: <479113.patch.5395ab995aca@nixpkgs.nixlore.dev>
In-Reply-To: <479113@nixpkgs.nixlore.dev>
References: <479113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479113/commits/5395ab995aca20a5363d31024bbf58a42c7d56ff
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/iputils/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
index 8f27c0509d83..93718dfd95e7 100644
--- a/pkgs/os-specific/linux/iputils/default.nix
+++ b/pkgs/os-specific/linux/iputils/default.nix
@@ -12,6 +12,7 @@
   libidn2,
   iproute2,
   apparmorRulesFromClosure,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -78,6 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/iputils/iputils";
     changelog = "https://github.com/iputils/iputils/releases/tag/${finalAttrs.version}";
