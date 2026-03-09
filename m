From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apparmor-profiles: use structuredAttrs instead of passAsFile
Date: Mon, 09 Mar 2026 14:58:39 +0000
Message-ID: <498254.patch.d2de2e3598c2@nixpkgs.nixlore.dev>
In-Reply-To: <498254@nixpkgs.nixlore.dev>
References: <498254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498254/commits/d2de2e3598c2a0bf3beded11131db11353bd327f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apparmor-profiles/test_config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apparmor-profiles/test_config.nix b/pkgs/by-name/ap/apparmor-profiles/test_config.nix
index 3aa3d2ee2b32..9d89e1e8572f 100644
--- a/pkgs/by-name/ap/apparmor-profiles/test_config.nix
+++ b/pkgs/by-name/ap/apparmor-profiles/test_config.nix
@@ -36,11 +36,11 @@
         ${bashInteractive}/bin/sh = icnu
         ${bashInteractive}/bin/bash = icnu
     '';
-    passAsFile = [ "header" ];
+    __structuredAttrs = true;
   }
   ''
     mkdir $out
-    cp $headerPath $out/logprof.conf
+    printf "%s" "$header" > $out/logprof.conf
     ln -s ${libapparmor.src}/utils/severity.db $out/severity.db
     sed '1,/\[qualifiers\]/d' ${libapparmor.src}/utils/logprof.conf >> $out/logprof.conf
   ''
