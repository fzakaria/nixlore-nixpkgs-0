From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] octavePackages.windows: Remove broken, add meta.platforms
Date: Wed, 04 Mar 2026 16:37:19 +0000
Message-ID: <496611.patch.eaf48a1fdec6@nixpkgs.nixlore.dev>
In-Reply-To: <496611@nixpkgs.nixlore.dev>
References: <496611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496611/commits/eaf48a1fdec606acb5d44bb084d09dce9ef90817
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is not broken on Linux/Darwin, those platforms don't have
COM interfaces. During Octave's "pkg install", it checks for this fact
and will error if they are not available, see below.

```
error: __COM__: Your system doesn't support the COM interface
```
---
 pkgs/development/octave-modules/windows/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/octave-modules/windows/default.nix b/pkgs/development/octave-modules/windows/default.nix
index 19febc53dee6..b28373831a63 100644
--- a/pkgs/development/octave-modules/windows/default.nix
+++ b/pkgs/development/octave-modules/windows/default.nix
@@ -43,6 +43,6 @@ buildOctavePackage rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ KarlJoad ];
     description = "Provides COM interface and additional functionality on Windows";
-    broken = true;
+    platforms = lib.platforms.windows;
   };
 }
