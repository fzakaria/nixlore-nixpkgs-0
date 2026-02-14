From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldns: install all outputs
Date: Sat, 14 Feb 2026 12:53:44 +0000
Message-ID: <490380.patch.eb5816a67afc@nixpkgs.nixlore.dev>
In-Reply-To: <490380@nixpkgs.nixlore.dev>
References: <490380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490380/commits/eb5816a67afcb0474b0402adf653e8e73f2b3003
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit defines `meta.outputsToInstall` for all outputs of ldns in
order to also install the examples.

This is useful because these examples are often used in production, such
as ldns-signzone for signing zones with nsd:
<https://jpmens.net/2022/11/06/dnssec-with-nlnetlabs-ldns-and-nsd/>

Besides, other distros install these tools by default as well.
---
 pkgs/by-name/ld/ldns/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ld/ldns/package.nix b/pkgs/by-name/ld/ldns/package.nix
index c5887ea25771..9ed395681c94 100644
--- a/pkgs/by-name/ld/ldns/package.nix
+++ b/pkgs/by-name/ld/ldns/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [ ];
     mainProgram = "drill";
+    outputsToInstall = finalAttrs.outputs;
     platforms = lib.platforms.unix;
   };
 })
