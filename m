From: "xxxxdc" <x2357110169@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libical: backport CVE-2026-136199
Date: Tue, 08 Dec 2026 06:17:44 +0000
Message-ID: <599081.patch.53efb13c376a@nixpkgs.nixlore.dev>
In-Reply-To: <599081@nixpkgs.nixlore.dev>
References: <599081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599081/commits/53efb13c376ae5373fb66039bd401ce576477d87
X-GitHub-Login: xxxxdc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
Assisted-by: ExPRESS (OpenAI GPT-6 Astra)
---
 pkgs/by-name/li/libical/CVE-2026-136199.patch | 15 +++++++++++++++
 pkgs/by-name/li/libical/package.nix           |  1 +
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/li/libical/CVE-2026-136199.patch

diff --git a/pkgs/by-name/li/libical/CVE-2026-136199.patch b/pkgs/by-name/li/libical/CVE-2026-136199.patch
new file mode 100644
index 000000000000..857e488a26d4
--- /dev/null
+++ b/pkgs/by-name/li/libical/CVE-2026-136199.patch
@@ -0,0 +1,15 @@
+--- a/src/libical/icalparser.c
++++ b/src/libical/icalparser.c
+@@ -1317,6 +1317,12 @@
+         }
+     }
+ 
++    parser->level = 0;
++    parser->state = ICALPARSER_SUCCESS;
++    parser->buffer_full = 0;
++    parser->continuation_line = 0;
++    parser->lineno = 0;
++    memset(parser->temp, 0, sizeof(parser->temp));
+     return parser->root_component;
+ }
+ 
diff --git a/pkgs/by-name/li/libical/package.nix b/pkgs/by-name/li/libical/package.nix
index 63b3fae8a7ec..8a9d2f8e207f 100644
--- a/pkgs/by-name/li/libical/package.nix
+++ b/pkgs/by-name/li/libical/package.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./respect-env-tzdir.patch
 
     ./static.patch
+    ./CVE-2026-136199.patch
   ];
 
   # Using install check so we do not have to manually set GI_TYPELIB_PATH
