From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/85] xzar-install: install pixz
Date: Sun, 24 May 2026 16:40:33 +0000
Message-ID: <523674.patch.518a15a9a49d@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/518a15a9a49d5edb559ffefc2000bb73b3537494
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar-install.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/xzar-install.sh b/xzar-install.sh
index 29f25d8dc526..e9b32d41224e 100644
--- a/xzar-install.sh
+++ b/xzar-install.sh
@@ -3,6 +3,7 @@
 set -euo pipefail
 
 nix-shell -p rustc cargo gcc pkg-config openssl --run "cargo install --git https://github.com/mkg20001/xzar xzar-client --bin xzar"
+nix profile install nixpkgs#pixz
 ~/.cargo/bin/xzar config add-server planai https://xzar.plan.ai "$XZAR_TOKEN"
 
 cp -L /etc/nix/nix.conf /etc/nix/nix.conf.
