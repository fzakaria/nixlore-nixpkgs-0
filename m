From: "Greg Lamberson" <lamberson@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lamco-rdp-server: set __structuredAttrs = true (NPV-166)
Date: Sun, 05 Jul 2026 04:42:36 +0000
Message-ID: <538578.patch.519620f6fbeb@nixpkgs.nixlore.dev>
In-Reply-To: <538578@nixpkgs.nixlore.dev>
References: <538578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538578/commits/519620f6fbeb9f9286dedcb1603895b9de85d4c8
X-GitHub-Login: glamberson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet requires new packages to enable __structuredAttrs; add it
alongside pname/version, matching the placement used by other
buildRustPackage (finalAttrs: {...}) derivations (e.g. ripgrep).
---
 pkgs/by-name/la/lamco-rdp-server/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/lamco-rdp-server/package.nix b/pkgs/by-name/la/lamco-rdp-server/package.nix
index a0a5f3303451..361dcf53cdb2 100644
--- a/pkgs/by-name/la/lamco-rdp-server/package.nix
+++ b/pkgs/by-name/la/lamco-rdp-server/package.nix
@@ -25,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lamco-rdp-server";
   version = "1.4.4";
 
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://github.com/lamco-admin/lamco-rdp-server/releases/download/v${finalAttrs.version}/lamco-rdp-server-${finalAttrs.version}.tar.xz";
     hash = "sha256-gMqzhHFpvRqZqhP1XAqMO3tUQRM6hRV5yhr7TKEeyek=";
