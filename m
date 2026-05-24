From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/85] feat: xzar
Date: Sun, 24 May 2026 16:40:23 +0000
Message-ID: <523674.patch.870dae0f674e@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/870dae0f674e32376940b120ae6131fc4504f08c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 xzar.sh

diff --git a/xzar.sh b/xzar.sh
new file mode 100644
index 000000000000..2ca72d2acb9c
--- /dev/null
+++ b/xzar.sh
@@ -0,0 +1,14 @@
+#!/usr/bin/env bash
+
+upload() {
+  ~/.cargo/bin/xzar --server planai upload --pin "$1" --desc $(readlink -f result) --leave-after-abandon 1m result
+}
+
+build() {
+  nix-build -A "$1"
+}
+
+build openclaw
+upload openclaw
+build ollama
+upload ollama
