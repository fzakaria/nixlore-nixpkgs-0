From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] _7zz: add 7z unpack hook to setup-hook
Date: Mon, 20 Apr 2026 18:54:13 +0000
Message-ID: <511832.patch.8a8c5e53c4ca@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/8a8c5e53c4cab6060266a6ec01837ee0b3683039
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_7/_7zz/setup-hook.sh | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_7/_7zz/setup-hook.sh b/pkgs/by-name/_7/_7zz/setup-hook.sh
index 97f2cc8a7694..c0d393795659 100644
--- a/pkgs/by-name/_7/_7zz/setup-hook.sh
+++ b/pkgs/by-name/_7/_7zz/setup-hook.sh
@@ -1,4 +1,12 @@
-unpackCmdHooks+=(_tryUnpackDmg)
+unpackCmdHooks+=(_tryUnpack7z _tryUnpackDmg)
+_tryUnpack7z() {
+    if ! [[ "$curSrc" =~ \.7z$ ]]; then return 1; fi
+    # silence ouput and progress logging via -bs and -bd
+    # can not restrict extract to $NIX_BUILD_CORES
+    # https://sourceforge.net/p/sevenzip/discussion/45797/thread/7d1b080ceb/
+    7zz x "$curSrc" -y -bso0 -bd
+}
+
 _tryUnpackDmg() {
     if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
     7zz x "$curSrc"
