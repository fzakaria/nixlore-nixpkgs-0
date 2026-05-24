From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/85] fix: build.sh
Date: Sun, 24 May 2026 16:40:25 +0000
Message-ID: <523674.patch.28b0ffd63cb3@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/28b0ffd63cb3e8428df3e8755d50009aec5e80cf
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 build.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/build.sh b/build.sh
index dc5170e4c240..373bda3c780f 100644
--- a/build.sh
+++ b/build.sh
@@ -4,8 +4,8 @@
 # tar cf nixpkgs.tar.xz -C /nix/store "$(basename "$OUT")" --xz
 
 git worktree add clean HEAD
-mv .git /tmp -v
+mv clean/.git /tmp -v
 tar cf nixpkgs.tar.xz clean --xz
-mv /tmp/.git . -v
+mv /tmp/.git clean -v
 git worktree remove clean
 
