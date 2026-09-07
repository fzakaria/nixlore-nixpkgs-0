From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simdutf: restrict patch to version 9.1.0
Date: Mon, 07 Sep 2026 22:10:35 +0000
Message-ID: <561057.patch.96bbea5cc74d@nixpkgs.nixlore.dev>
In-Reply-To: <561057@nixpkgs.nixlore.dev>
References: <561057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561057/commits/96bbea5cc74ddf540827d980513a73f937f323c5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simdutf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
index 6157622c3450..542b6f7248e2 100644
--- a/pkgs/by-name/si/simdutf/package.nix
+++ b/pkgs/by-name/si/simdutf/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # https://github.com/simdutf/simdutf/issues/1032
   # FIXME: remove in next release
-  patches = lib.optionals stdenv.hostPlatform.isLoongArch64 [
+  patches = lib.optionals (stdenv.hostPlatform.isLoongArch64 && finalAttrs.version == "9.1.0") [
     (fetchpatch2 {
       url = "https://github.com/simdutf/simdutf/commit/1f8ef080486c31cbd70db21a05a008700eb03aae.patch?full_index=1";
       hash = "sha256-p1qJFUQ4KhSSLSBIiC9se/TxrWFqywdVKNgh78TkMyE=";
