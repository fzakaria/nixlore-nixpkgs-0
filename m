From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap: remove vendored ncat CA bundle
Date: Wed, 21 Oct 2026 11:02:18 +0000
Message-ID: <576788.patch.f44226b872b5@nixpkgs.nixlore.dev>
In-Reply-To: <576788@nixpkgs.nixlore.dev>
References: <576788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576788/commits/f44226b872b56fbd51ba2ab6166d3087dd9a19a0
X-GitHub-Login: nixpkgs-ci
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
(cherry picked from commit c94c4033dabde3e221a1e1cad47211d23f37e829)
---
 pkgs/by-name/nm/nmap/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index c4c3b232b87b..b63472fb9dbf 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -38,6 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     install -m 444 -D nselib/data/passwords.lst $out/share/wordlists/nmap.lst
+
+    # ncat trusts the union of the OpenSSL default store and this vendored bundle.
+    # Remove the bundle so that ncat uses only the system store.
+    rm -r $out/share/ncat
   '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
