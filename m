From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/85] feat: build ollama flavours
Date: Sun, 24 May 2026 16:40:29 +0000
Message-ID: <523674.patch.0170681129bb@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/0170681129bb919d2bea3f8081ebb7136cd3694a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/xzar.sh b/xzar.sh
index e4368d246f86..372db4858c77 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -10,5 +10,7 @@ build() {
 
 build openclaw
 upload openclaw
-build ollama
-upload ollama
+for flavour in cpu rocm cuda vulkan; do
+  build "ollama-$flavour"
+  upload "ollama/$flavour"
+done
