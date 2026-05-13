From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unblob: skip romfs and yaffs handler tests
Date: Wed, 13 May 2026 15:43:21 +0000
Message-ID: <519827.patch.2988f532acb2@nixpkgs.nixlore.dev>
In-Reply-To: <519827@nixpkgs.nixlore.dev>
References: <519827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519827/commits/2988f532acb2788623f6ca4331ee13da1b43044a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unblob/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
index af6967c337d5..0a8c427d0947 100644
--- a/pkgs/by-name/un/unblob/package.nix
+++ b/pkgs/by-name/un/unblob/package.nix
@@ -130,6 +130,9 @@ python3.pkgs.buildPythonApplication rec {
     "test_all_handlers[filesystem.extfs]"
     # regression in erofs-utils 1.9 https://github.com/onekey-sec/unblob/commit/c7c9f20dd871a5694d41a95ca3041eb0c98e257a
     "test_all_handlers[filesystem.android.erofs]"
+    # unblob's landlock sandbox denies hardlinks within the extract dir (EXDEV). https://github.com/onekey-sec/unblob/issues/1210
+    "test_all_handlers[filesystem.romfs]"
+    "test_all_handlers[filesystem.yaffs]"
   ];
 
   passthru = {
