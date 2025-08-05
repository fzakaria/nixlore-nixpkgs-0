From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] hydra: disable nixpkgs-update
Date: Tue, 05 Aug 2025 20:15:21 +0000
Message-ID: <431250.patch.a1af4674aabb@nixpkgs.nixlore.dev>
In-Reply-To: <431250@nixpkgs.nixlore.dev>
References: <431250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431250/commits/a1af4674aabb2b0c6ed6324297ff6831edc27a13
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prevent the bot from sending PRs where the only upstream change is a flake.lock update

(cherry picked from commit 3ebec4d8ca7f14392db8fad958ae0a77aeb8fd3c)
---
 pkgs/by-name/hy/hydra/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 3feeeed41fb1..1e5c1d91ab9b 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -131,6 +131,7 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hydra";
   version = "0-unstable-2025-06-15";
+  # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "NixOS";
