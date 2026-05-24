From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/85] xzar: darwin support
Date: Sun, 24 May 2026 16:40:35 +0000
Message-ID: <523674.patch.77aa32dc84e5@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/77aa32dc84e5aaddad2dfec1af2e2bc029e272ff
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/xzar.sh b/xzar.sh
index a39a528cc55a..8ca8b7f483af 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -12,7 +12,11 @@ build() {
 
 build openclaw
 upload openclaw
-for flavour in cpu rocm cuda vulkan; do
+flavours="cpu"
+if [ "$(uname)" != "Darwin" ]; then
+  flavours="cpu rocm cuda vulkan"
+fi
+for flavour in $flavours; do
   build "ollama-$flavour"
   upload "ollama/$flavour"
 done
