From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/77] ibmcloud-cli: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:34 +0000
Message-ID: <541166.patch.4a59a9d8dca3@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/4a59a9d8dca3e8ff7c4f33038fe891296080fe55
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibmcloud-cli/package.nix | 8 +-------
 pkgs/by-name/ib/ibmcloud-cli/update.sh   | 1 -
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/ib/ibmcloud-cli/package.nix b/pkgs/by-name/ib/ibmcloud-cli/package.nix
index d4048cfd7ef4..ae09b5cb8e96 100644
--- a/pkgs/by-name/ib/ibmcloud-cli/package.nix
+++ b/pkgs/by-name/ib/ibmcloud-cli/package.nix
@@ -21,13 +21,7 @@ let
       "s390x"
     else
       throw "Unsupported arch: ${stdenv.hostPlatform.system}";
-  platform =
-    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-      "macos_arm64"
-    else if stdenv.hostPlatform.isDarwin then
-      "macos"
-    else
-      "linux_${arch}";
+  platform = if stdenv.hostPlatform.isDarwin then "macos_arm64" else "linux_${arch}";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ibmcloud-cli";
diff --git a/pkgs/by-name/ib/ibmcloud-cli/update.sh b/pkgs/by-name/ib/ibmcloud-cli/update.sh
index 26f1525a3202..2d340e8d12ee 100755
--- a/pkgs/by-name/ib/ibmcloud-cli/update.sh
+++ b/pkgs/by-name/ib/ibmcloud-cli/update.sh
@@ -19,7 +19,6 @@ for system in \
     i686-linux \
     powerpc64le-linux \
     s390x-linux \
-    x86_64-darwin \
     aarch64-darwin; do
     tmp=$(mktemp -d)
     curl -fsSL -o $tmp/ibmcloud-cli $(nix-instantiate --eval -E "with import ./. {}; ibmcloud-cli.src.url" --system "$system" | tr -d '"')
