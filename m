From: "Frank Vasquez" <frank.vasquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/pam-file-contents: drop yescrypt from expected chfn rules
Date: Sat, 14 Nov 2026 01:02:32 +0000
Message-ID: <587918.patch.92d3a90ed724@nixpkgs.nixlore.dev>
In-Reply-To: <587918@nixpkgs.nixlore.dev>
References: <587918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587918/commits/92d3a90ed724caace1697af10821ef504a6795e7
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/pam stopped passing yescrypt to pam_unix in #541548, but the
expected-lines list in test_chfn.py was never updated, so the test has
failed on Hydra since.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/pam/test_chfn.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/pam/test_chfn.py b/nixos/tests/pam/test_chfn.py
index 900feb35f4b3..cc4e9cb8a4a4 100644
--- a/nixos/tests/pam/test_chfn.py
+++ b/nixos/tests/pam/test_chfn.py
@@ -8,7 +8,7 @@ expected_lines = {
     "auth sufficient @@pam@@/lib/security/pam_rootok.so",
     "auth sufficient @@pam@@/lib/security/pam_unix.so likeauth try_first_pass",
     "password sufficient @@pam_krb5@@/lib/security/pam_krb5.so use_first_pass",
-    "password sufficient @@pam@@/lib/security/pam_unix.so nullok yescrypt",
+    "password sufficient @@pam@@/lib/security/pam_unix.so nullok",
     "session optional @@pam_krb5@@/lib/security/pam_krb5.so",
     "session required @@pam@@/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0",
     "session required @@pam@@/lib/security/pam_unix.so",
