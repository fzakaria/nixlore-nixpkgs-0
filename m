From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] nmrpflash: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 01:51:02 +0000
Message-ID: <488549.patch.71bfa5e237c7@nixpkgs.nixlore.dev>
In-Reply-To: <488549@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549/commits/71bfa5e237c7c112c5274f216ff713bce76bfe77
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmrpflash/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nm/nmrpflash/package.nix b/pkgs/by-name/nm/nmrpflash/package.nix
index ac616ee67405..b365c5737a7a 100644
--- a/pkgs/by-name/nm/nmrpflash/package.nix
+++ b/pkgs/by-name/nm/nmrpflash/package.nix
@@ -24,8 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     libpcap
   ];
 
-  PREFIX = "${placeholder "out"}";
-  STANDALONE_VERSION = finalAttrs.version;
+  env = {
+    PREFIX = "${placeholder "out"}";
+    STANDALONE_VERSION = finalAttrs.version;
+  };
 
   preInstall = ''
     mkdir -p $out/bin
