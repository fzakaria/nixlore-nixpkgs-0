From: "Ingo Blechschmidt" <iblech@speicherleck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replaceDirectDependencies: try rewriting with more effort
Date: Mon, 26 Oct 2026 22:18:10 +0000
Message-ID: <579409.patch.51be81134501@nixpkgs.nixlore.dev>
In-Reply-To: <579409@nixpkgs.nixlore.dev>
References: <579409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579409/commits/51be811345018fe57c0a36e364fd401033f74613
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../replace-direct-dependencies.nix             | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/build-support/replace-direct-dependencies.nix b/pkgs/build-support/replace-direct-dependencies.nix
index 3a51763282e5..f0deb5e222b1 100644
--- a/pkgs/build-support/replace-direct-dependencies.nix
+++ b/pkgs/build-support/replace-direct-dependencies.nix
@@ -61,6 +61,16 @@ else
                 exit 1
             fi
             echo "s|$oldBasename|$newBasename|g" >> rewrite.sed
+            # If the name parts agree, we can also rewrite the old hash by the new.
+            # Binaries sometimes contain the full string ("hash-name") only in
+            # garbled form, but at least with the hash intact. For instance
+            # this happens when compilers optimize string operations into
+            # vector stores.
+            if [ "''${oldBasename:32}" = "''${newBasename:32}" ]; then
+                echo "s|''${oldBasename:0:32}|''${newBasename:0:32}|g" >> rewrite.sed
+            else
+                echo "''${oldBasename:0:32} $oldBasename" >> name-changing
+            fi
         done
     }
     createRewriteScript ${
@@ -79,4 +89,11 @@ else
       )
     }
     nix-store --dump ${drv} | sed -f rewrite.sed | nix-store --restore $out
+    if [ -e name-changing ]; then
+        while read -r oldHash oldBasename; do
+            if nix-store --dump $out | grep -aqF "$oldHash"; then
+                echo "warning: $out still contains the hash of $oldBasename" >&2
+            fi
+        done < name-changing
+    fi
   ''
