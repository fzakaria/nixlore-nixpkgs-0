From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/77] confluent-cli: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:17 +0000
Message-ID: <541166.patch.2a92b8f5ebb1@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/2a92b8f5ebb11b37e2b3641891f1c984296e8245
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confluent-cli/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/confluent-cli/update.sh b/pkgs/by-name/co/confluent-cli/update.sh
index e237957438f0..402304aa903e 100755
--- a/pkgs/by-name/co/confluent-cli/update.sh
+++ b/pkgs/by-name/co/confluent-cli/update.sh
@@ -23,7 +23,6 @@ fi
 for i in \
     "x86_64-linux linux_amd64" \
     "aarch64-linux linux_arm64" \
-    "x86_64-darwin darwin_amd64" \
     "aarch64-darwin darwin_arm64"; do
     set -- $i
     hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/$latestVersion/confluent_${latestVersion}_$2.tar.gz"))
