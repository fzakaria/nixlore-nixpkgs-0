From: "Andrew Berry" <andrew@furrypawsca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] sqlite: add patches for CVE-2026-119586
Date: Fri, 04 Dec 2026 11:45:22 +0000
Message-ID: <597473.patch.d2c90dbbd064@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/d2c90dbbd06455c58c761afc4a623322c54efe67
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114522.So0QtMcO4hTg_uPup653zantsMH7fJCH9PsmKX2BvVU@z>

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 3f3a74f250ade5aec1999a19f35e48670b5f2fcd)
---
 pkgs/development/libraries/sqlite/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 1f3aaf56692f..2f26968708c8 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -67,6 +67,28 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://src.fedoraproject.org/rpms/sqlite/raw/faea37529752d0134154f3678443e2822a105834/f/sqlite-3.53.3-fix-fts3corrupt4-test.patch";
       hash = "sha256-cfwBOomIjm8szInOqKZfg2lmRM9K663ujKR3wVmAtrE=";
     })
+
+    # CVE-2026-119586, backported by openSUSE
+    # https://sqlite.org/src/info/d684ccc9ec4e41d8
+    (fetchurl {
+      url = "https://build.opensuse.org/public/source/openSUSE:Factory/sqlite3/sqlite-3.54.1-CVE-2026-119586-recover-strip-trailing-sql.patch?rev=180";
+      hash = "sha256-DyHzz+bTMZOIMIdLlQKfwYEzkIalwKV6dN7YSUNwg+M=";
+    })
+    # https://sqlite.org/src/info/f2be7c2a98f2dc65
+    (fetchurl {
+      url = "https://build.opensuse.org/public/source/openSUSE:Factory/sqlite3/sqlite-3.54.1-CVE-2026-119586-recover-safe-mode.patch?rev=180";
+      hash = "sha256-WH3oOdvDqr379IjP9c7+eW5rKvo9YuJ8cMEIbQVHQlY=";
+    })
+    # https://sqlite.org/src/info/d486e997908bbd1b
+    (fetchurl {
+      url = "https://build.opensuse.org/public/source/openSUSE:Factory/sqlite3/sqlite-3.54.1-CVE-2026-119586-safe-mode-hardening.patch?rev=180";
+      hash = "sha256-4tk8k1JWVY8v0lQ2Vj/zPiScShvob+6NmgP3jn0JqQQ=";
+    })
+    # https://sqlite.org/src/info/8981033053d69c0a
+    (fetchurl {
+      url = "https://build.opensuse.org/public/source/openSUSE:Factory/sqlite3/sqlite-3.54.1-CVE-2026-119586-dump-recover-hardening.patch?rev=180";
+      hash = "sha256-mzTIhEfZY0U1UPcw+1We4mfxBhwOUoMEd33tr9Q5ZLE=";
+    })
   ];
 
   # capi3c.test is a copy of capi3.test, but upstream only disabled the
