From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autenticacao-gov-pt-bin: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:39:14 +0000
Message-ID: <577806.patch.d3ce351d55a3@nixpkgs.nixlore.dev>
In-Reply-To: <577806@nixpkgs.nixlore.dev>
References: <577806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577806/commits/d3ce351d55a304a90b0ff5757eaf8f8c6664e6ee
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
index ed7904ffd45f..53efe829cc61 100644
--- a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
+++ b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
@@ -1,5 +1,6 @@
 {
   autoPatchelfHook,
+  cacert,
   ccid,
   cjson,
   copyDesktopItems,
@@ -119,6 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r pteid_out/files/bin $out/app
     cp -r pteid_out/files/lib/lib{pteid,CMD}* $out/app/lib/
     cp -r pteid_out/files/share/certs $out/app/share
+    rm $out/app/share/certs/cacerts.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/app/share/certs/cacerts.pem
     cp -r pteid_out/files/share/icons $out/share
   '';
 
