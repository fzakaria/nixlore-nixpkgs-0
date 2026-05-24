From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/85] xzar: append arch
Date: Sun, 24 May 2026 16:40:34 +0000
Message-ID: <523674.patch.519c6e005434@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/519c6e005434fcf73f0dd64b9bac38fc5cd99724
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xzar.sh b/xzar.sh
index 67743c413b9b..a39a528cc55a 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -3,7 +3,7 @@
 set -euxo pipefail
 
 upload() {
-  ~/.cargo/bin/xzar --server planai upload --pin "$1" --desc $(readlink -f result) --leave-after-abandon 1m result
+  ~/.cargo/bin/xzar --server planai upload --pin "$1/$(nix-instantiate --eval -E 'builtins.currentSystem' | tr -d '"')" --desc $(readlink -f result) --leave-after-abandon 1m result
 }
 
 build() {
