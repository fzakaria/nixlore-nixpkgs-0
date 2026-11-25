From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dnscrypt-proxy: mark broken on darwin
Date: Wed, 25 Nov 2026 23:34:14 +0000
Message-ID: <593341.patch.6d5f48a0cc09@nixpkgs.nixlore.dev>
In-Reply-To: <593341@nixpkgs.nixlore.dev>
References: <593341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593341/commits/6d5f48a0cc09b74ba5e832a4a82a450b3a5d26ff
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index 159e6bad71a8..08154dd6e0b4 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   fetchpatch,
@@ -36,6 +37,8 @@ buildGoModule (finalAttrs: {
   passthru.tests = { inherit (nixosTests) dnscrypt-proxy; };
 
   meta = {
+    # TestUDPListenerReplySource fails on Darwin.
+    broken = stdenv.hostPlatform.isDarwin;
     changelog = "https://github.com/DNSCrypt/dnscrypt-proxy/blob/${finalAttrs.version}/ChangeLog";
     description = "Tool that provides secure DNS resolution";
     license = lib.licenses.isc;
