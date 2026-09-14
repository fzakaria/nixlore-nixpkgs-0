From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/apparmor: use structuredAttrs instead of passAsFile
Date: Mon, 14 Sep 2026 10:50:42 +0000
Message-ID: <563167.patch.d32475c96a52@nixpkgs.nixlore.dev>
In-Reply-To: <563167@nixpkgs.nixlore.dev>
References: <563167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563167/commits/d32475c96a522d26d9439c63309443912ef4fb78
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/apparmor.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
index 341c343adb44..7e33dd027e73 100644
--- a/nixos/modules/security/apparmor.nix
+++ b/nixos/modules/security/apparmor.nix
@@ -190,10 +190,11 @@ in
               ${config.users.defaultUserShell} = icnu
           '';
           footer = "${pkgs.apparmor-utils}/etc/apparmor/logprof.conf";
-          passAsFile = [ "header" ];
+          strictDeps = true;
+          __structuredAttrs = true;
         }
         ''
-          cp $headerPath $out
+          printf "%s" "$header" > $out
           sed '1,/\[qualifiers\]/d' $footer >> $out
         '';
 
