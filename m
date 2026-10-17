From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/49] python3Packages.nftables: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:17 +0000
Message-ID: <575230.patch.70113404a5b7@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/70113404a5b766e031ba6cbbecd26decfa4b059c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nftables/python.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
index 0a7856ea6535..072fe5730043 100644
--- a/pkgs/os-specific/linux/nftables/python.nix
+++ b/pkgs/os-specific/linux/nftables/python.nix
@@ -9,8 +9,6 @@ buildPythonPackage (finalAttrs: {
   inherit (nftables) version src;
   pyproject = true;
 
-  __structuredAttrs = true;
-
   postPatch = ''
     substituteInPlace "src/nftables.py" \
       --replace-fail 'NFTABLES_VERSION = "0.1"' 'NFTABLES_VERSION = "${finalAttrs.version}"' \
