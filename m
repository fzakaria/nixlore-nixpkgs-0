From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nftables: fix version & modernize
Date: Sun, 26 Jul 2026 05:27:04 +0000
Message-ID: <545846.patch.ca41c4bad173@nixpkgs.nixlore.dev>
In-Reply-To: <545846@nixpkgs.nixlore.dev>
References: <545846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545846/commits/ca41c4bad173fd7bce434435b77551fb77946be3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c40e052b8e3989dd4c6d3883c315ad886d74ca77)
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
