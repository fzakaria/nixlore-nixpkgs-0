From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nftables: fix version & modernize
Date: Sat, 25 Jul 2026 02:42:21 +0000
Message-ID: <545471.patch.c40e052b8e39@nixpkgs.nixlore.dev>
In-Reply-To: <545471@nixpkgs.nixlore.dev>
References: <545471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545471/commits/c40e052b8e3989dd4c6d3883c315ad886d74ca77
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nftables/python.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
index f010993a9083..0a7856ea6535 100644
--- a/pkgs/os-specific/linux/nftables/python.nix
+++ b/pkgs/os-specific/linux/nftables/python.nix
@@ -4,13 +4,16 @@
   nftables,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "nftables";
   inherit (nftables) version src;
   pyproject = true;
 
+  __structuredAttrs = true;
+
   postPatch = ''
     substituteInPlace "src/nftables.py" \
+      --replace-fail 'NFTABLES_VERSION = "0.1"' 'NFTABLES_VERSION = "${finalAttrs.version}"' \
       --replace-fail "libnftables.so.1" "${nftables}/lib/libnftables.so.1"
   '';
 
@@ -29,4 +32,4 @@ buildPythonPackage {
       maintainers
       ;
   };
-}
+})
