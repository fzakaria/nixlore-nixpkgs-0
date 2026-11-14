From: "Gerd Flaig" <gefla@pond.sub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] empserver: disable tests on aarch64-linux
Date: Sat, 14 Nov 2026 13:00:13 +0000
Message-ID: <588160.patch.840d2893aee6@nixpkgs.nixlore.dev>
In-Reply-To: <588160@nixpkgs.nixlore.dev>
References: <588160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588160/commits/840d2893aee6b59fddf1b4094a4675d0846db1d1
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The smoke-test's journal.log check fails on aarch64-linux, breaking
the build. Disable the check phase on that platform.

Assisted-by: Oh My Pi (DeepSeek v4.1 flash)
---
 pkgs/by-name/em/empserver/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/em/empserver/package.nix b/pkgs/by-name/em/empserver/package.nix
index 62e9f3ac1280..4c6003a9f943 100644
--- a/pkgs/by-name/em/empserver/package.nix
+++ b/pkgs/by-name/em/empserver/package.nix
@@ -55,7 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./bootstrap
   '';
 
-  doCheck = true;
+  # The smoke-test fails on aarch64-linux (journal.log mismatch);
+  # disable the check phase there until it is fixed upstream.
+  # This can be reverted to `doCheck = true` with the next upstream release
+  # which will contain https://github.com/gefla/empserver/commit/52926dafa264c1be47757d0cd4fed15678d45ba3
+  doCheck = stdenv.hostPlatform.system != "aarch64-linux";
 
   meta = {
     description = "Multi-player, client/server Internet based war game";
