From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] zxing: avoid warning when no arguments are passed
Date: Sun, 21 Dec 2025 10:05:14 +0000
Message-ID: <472926.patch.9ee03b77d47e@nixpkgs.nixlore.dev>
In-Reply-To: <472926@nixpkgs.nixlore.dev>
References: <472926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472926/commits/9ee03b77d47ee43516903db4c82637a67311a37a
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxing/zxing.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zx/zxing/zxing.sh b/pkgs/by-name/zx/zxing/zxing.sh
index dbc2083c0658..7c81c50aa451 100644
--- a/pkgs/by-name/zx/zxing/zxing.sh
+++ b/pkgs/by-name/zx/zxing/zxing.sh
@@ -1,6 +1,6 @@
 #! /bin/sh
 choice="$1";
-shift
+[ "$#" = "0" ] || shift;
 case "$choice" in
     encode | create | write | CommandLineEncoder)
         @out@/bin/zxing-cmdline-encoder "$@";
