From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] audit: disable parallel checking
Date: Wed, 17 Sep 2025 22:12:12 +0000
Message-ID: <443881.patch.7b2119e808db@nixpkgs.nixlore.dev>
In-Reply-To: <443881@nixpkgs.nixlore.dev>
References: <443881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443881/commits/7b2119e808db110fdb818b6b0995a6691032dc86
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On machines with a high CPU count these tests fail otherwise.
---
 pkgs/by-name/au/audit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 617d1f30f6d0..0d15f609d7dd 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pythonImportsCheck = [ "audit" ];
 
+  enableParallelChecking = false;
   doCheck = true;
 
   postInstall = ''
