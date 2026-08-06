From: =?utf-8?q?Linus_J=C3=A4ger?= <34212061+linus307@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/38] nixos/security.wrappers: include CAP_LAST_CAP when raising ambient capabilities
Date: Thu, 06 Aug 2026 19:12:23 +0000
Message-ID: <549961.patch.dfba3a7bc1fa@nixpkgs.nixlore.dev>
In-Reply-To: <549961@nixpkgs.nixlore.dev>
References: <549961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549961/commits/dfba3a7bc1faf13a531e9f4249df3e93a25d228c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/wrapper.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
index 6d0be0879440..c2fd8a02a193 100644
--- a/nixos/modules/security/wrappers/wrapper.c
+++ b/nixos/modules/security/wrappers/wrapper.c
@@ -116,7 +116,7 @@ static int make_caps_ambient(const char *self_path) {
         return 1;
     }
     uint64_t set = user_data[0].permitted | (uint64_t)user_data[1].permitted << 32;
-    for (unsigned cap = 0; cap < last_cap; cap++) {
+    for (unsigned cap = 0; cap <= last_cap; cap++) {
         if (!(set & (1ULL << cap))) {
             continue;
         }
