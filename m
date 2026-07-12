From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/77] vault-bin: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:02 +0000
Message-ID: <541166.patch.d5625ce08602@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/d5625ce08602b4704a6be84915d2b4aae96f7c96
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault-bin/update-bin.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/va/vault-bin/update-bin.sh b/pkgs/by-name/va/vault-bin/update-bin.sh
index 8a3ff2504196..90055597b9cf 100755
--- a/pkgs/by-name/va/vault-bin/update-bin.sh
+++ b/pkgs/by-name/va/vault-bin/update-bin.sh
@@ -27,7 +27,6 @@ VAULT_VER=$(curl -Ls -w "%{url_effective}" -o /dev/null https://github.com/hashi
 
 VAULT_LINUX_X86_SHA256=$(calc_hash "$VAULT_VER" "linux_386")
 VAULT_LINUX_X64_SHA256=$(calc_hash "$VAULT_VER" "linux_amd64")
-VAULT_DARWIN_X64_SHA256=$(calc_hash "$VAULT_VER" "darwin_amd64")
 VAULT_LINUX_AARCH64_SHA256=$(calc_hash "$VAULT_VER" "linux_arm64")
 VAULT_DARWIN_AARCH64_SHA256=$(calc_hash "$VAULT_VER" "darwin_arm64")
 
@@ -35,6 +34,5 @@ sed -i "s/version = \".*\"/version = \"$VAULT_VER\"/" "$NIX_DRV"
 
 replace_sha "i686-linux" "$VAULT_LINUX_X86_SHA256"
 replace_sha "x86_64-linux" "$VAULT_LINUX_X64_SHA256"
-replace_sha "x86_64-darwin" "$VAULT_DARWIN_X64_SHA256"
 replace_sha "aarch64-linux" "$VAULT_LINUX_AARCH64_SHA256"
 replace_sha "aarch64-darwin" "$VAULT_DARWIN_AARCH64_SHA256"
