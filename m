From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib/formats: fix tests
Date: Wed, 13 May 2026 19:36:32 +0000
Message-ID: <519891.patch.cf5266fbda45@nixpkgs.nixlore.dev>
In-Reply-To: <519891@nixpkgs.nixlore.dev>
References: <519891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519891/commits/cf5266fbda45ded5e114f9b8b58d1c0eb3ab6cc1
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index ee5b8aaec1a0..8c87c868de75 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -978,9 +978,9 @@ optionalAttrs allowAliases aliases
               __structuredAttrs = true;
             }
             ''
-              importsPath="$TMPDIR/imports"
+              export importsPath="$TMPDIR/imports"
               printf "%s" "$imports" > "$importsPath"
-              valuePath="$TMPDIR/value"
+              export valuePath="$TMPDIR/value"
               printf "%s" "$value" > "$valuePath"
               cat "$valuePath"
               python3 "$pythonGen" > $out
@@ -1027,7 +1027,7 @@ optionalAttrs allowAliases aliases
                 __structuredAttrs = true;
               }
               ''
-                valuePath="$TMPDIR/value"
+                export valuePath="$TMPDIR/value"
                 printf "%s" "$value" > "$valuePath"
                 python3 "$pythonGen" > $out
                 xmllint $out > /dev/null
