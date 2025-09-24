From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix-tlspol: restrict to linux
Date: Wed, 24 Sep 2025 00:08:14 +0000
Message-ID: <445667.patch.32d76a9d8d22@nixpkgs.nixlore.dev>
In-Reply-To: <445667@nixpkgs.nixlore.dev>
References: <445667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445667/commits/32d76a9d8d22e16e67ad6f3a046315f65069d307
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build fails with:

```
Building subPackage .
internal/config.go:86:18: undefined: unix.InotifyInit
internal/config.go:91:16: undefined: unix.InotifyAddWatch
internal/config.go:91:50: undefined: unix.IN_CLOSE_WRITE
```
---
 pkgs/by-name/po/postfix-tlspol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/postfix-tlspol/package.nix b/pkgs/by-name/po/postfix-tlspol/package.nix
index 7afaaf2c3c81..e8cf6fae0bff 100644
--- a/pkgs/by-name/po/postfix-tlspol/package.nix
+++ b/pkgs/by-name/po/postfix-tlspol/package.nix
@@ -37,5 +37,6 @@ buildGoModule rec {
       valodim
     ];
     mainProgram = "postfix-tlspol";
+    platforms = lib.platforms.linux;
   };
 }
