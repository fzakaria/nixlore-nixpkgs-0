From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: mark unbroken on darwin
Date: Wed, 19 Nov 2025 10:23:09 +0000
Message-ID: <463142.patch.e304573b44d3@nixpkgs.nixlore.dev>
In-Reply-To: <463142@nixpkgs.nixlore.dev>
References: <463142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463142/commits/e304573b44d389be99e03dfda63915310160917b
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per [this comment](https://github.com/NixOS/nixpkgs/pull/444594#issuecomment-3546528904),
anki works on darwin again, so let's unbreak it.

I don't have a mac to test myself
---
 pkgs/by-name/an/anki/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index ec4f2405a974..c3504efd0962 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -311,12 +311,5 @@ python3Packages.buildPythonApplication rec {
       junestepp
       oxij
     ];
-    # Reported to crash at launch on darwin (as of 2.1.65)
-    broken = stdenv.hostPlatform.isDarwin;
-    badPlatforms = [
-      # pyqt6-webengine is broken on darwin
-      # https://github.com/NixOS/nixpkgs/issues/375059
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 }
