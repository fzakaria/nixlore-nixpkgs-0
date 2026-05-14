From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: replace `replace` with `sed`
Date: Thu, 14 May 2026 15:09:52 +0000
Message-ID: <519764.c4451955544@nixpkgs.nixlore.dev>
In-Reply-To: <519764@nixpkgs.nixlore.dev>
References: <519764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519764#issuecomment-4451955544
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index 8f7efd2ab8..c59848a7fa 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -395,10 +395,11 @@
     # path, not their relative state directory path. This gets rid of
     # warnings and means we don't have to link back to lib from the
     # state directory.
-    ${replace}/bin/replace-literal -f -r -e '../../lib' "$out/share/gitlab/lib" config
-    ${replace}/bin/replace-literal -f -r -e '../lib' "$out/share/gitlab/lib" config
-    ${replace}/bin/replace-literal -f -r -e "require_relative 'application'" "require_relative '$out/share/gitlab/config/application'" config
-    ${replace}/bin/replace-literal -f -r -e 'require_relative "/home/git/gitlab/lib/gitlab/puma/error_handler"' "require_relative '$out/share/gitlab/lib/gitlab/puma/error_handler'" config
+    # replace-quiet is used as we're not filtering the files for the specific string
+    substituteInPlace $(find config -type f) --replace-quiet "../../lib" "$out/share/gitlab/lib"
+    substituteInPlace $(find config -type f) --replace-quiet "../lib" "$out/share/gitlab/lib"
+    substituteInPlace $(find config -type f) --replace-quiet "require_relative 'application'" "require_relative '$out/share/gitlab/config/application'"
+    substituteInPlace $(find config -type f) --replace-quiet "require_relative \"/home/git/gitlab/lib/gitlab/puma/error_handler\"" "require_relative \"$out/share/gitlab/lib/gitlab/puma/error_handler\""
   '';

   buildPhase = ''
```
works for me.
