From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hostname-debian: enable strictDeps, enable structuredAttrs
Date: Wed, 09 Dec 2026 23:12:39 +0000
Message-ID: <600084.patch.50c93c88a070@nixpkgs.nixlore.dev>
In-Reply-To: <600084@nixpkgs.nixlore.dev>
References: <600084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600084/commits/50c93c88a07071be7d04dc65a656179c1697a977
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hostname-debian/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ho/hostname-debian/package.nix b/pkgs/by-name/ho/hostname-debian/package.nix
index 225abf7f01f9..b2c90f882d87 100644
--- a/pkgs/by-name/ho/hostname-debian/package.nix
+++ b/pkgs/by-name/ho/hostname-debian/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     "prefix=${placeholder "out"}"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://salsa.debian.org/meskes/hostname/-/blob/${finalAttrs.src.tag}/debian/changelog";
     description = "Utility to set/show the host name or domain name";
