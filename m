From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/85] xzar: fail on upload failure
Date: Sun, 24 May 2026 16:40:32 +0000
Message-ID: <523674.patch.c9a4c61c73d1@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/c9a4c61c73d1f6d1eedfc4ebf7ef8f932b6817c5
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/xzar.sh b/xzar.sh
index f9fb64df0920..67743c413b9b 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -1,5 +1,7 @@
 #!/usr/bin/env bash
 
+set -euxo pipefail
+
 upload() {
   ~/.cargo/bin/xzar --server planai upload --pin "$1" --desc $(readlink -f result) --leave-after-abandon 1m result
 }
