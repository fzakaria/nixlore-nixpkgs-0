From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap: remove vendored ncat CA bundle
Date: Tue, 20 Oct 2026 22:11:08 +0000
Message-ID: <576568.patch.c94c4033dabd@nixpkgs.nixlore.dev>
In-Reply-To: <576568@nixpkgs.nixlore.dev>
References: <576568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576568/commits/c94c4033dabde3e221a1e1cad47211d23f37e829
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ncat loads the OpenSSL default verify paths and then also
share/ncat/ca-bundle.crt (123 roots, stale, trusts AAA Certificate
Services). The trust store is the union of both. Thus an update of
cacert, or SSL_CERT_FILE / NIX_SSL_CERT_FILE, cannot remove a root.

Remove the bundle. ncat ignores the load failure and uses only the
system store. NSE does not verify certificates and does not use it.

Part of #576541.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/nm/nmap/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index f953ae7ac415..eb517d99d818 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     install -m 444 -D nselib/data/passwords.lst $out/share/wordlists/nmap.lst
+
+    # ncat trusts the union of the OpenSSL default store and this vendored bundle.
+    # Remove the bundle so that ncat uses only the system store.
+    rm -r $out/share/ncat
   '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
