From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.dragonfly: mark as linux only
Date: Sun, 19 Apr 2026 00:00:16 +0000
Message-ID: <511271.patch.77e7e6b150ee@nixpkgs.nixlore.dev>
In-Reply-To: <511271@nixpkgs.nixlore.dev>
References: <511271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511271/commits/77e7e6b150ee92b4cc820ec9dcee22f5e83ce6a6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin, it fails to install because:

>   - pyobjc not installed
>   - py-applescript not installed

These are not packaged in nixpkgs. Until someone shows up to do the
work, let's mark the package as linux only.
---
 pkgs/development/python-modules/dragonfly/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dragonfly/default.nix b/pkgs/development/python-modules/dragonfly/default.nix
index 5ca74c336437..ea48b805e07f 100644
--- a/pkgs/development/python-modules/dragonfly/default.nix
+++ b/pkgs/development/python-modules/dragonfly/default.nix
@@ -79,6 +79,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/dictation-toolbox/dragonfly";
     changelog = "https://github.com/dictation-toolbox/dragonfly/blob/${version}/CHANGELOG.rst";
     license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.linux;
     maintainers = [ ];
   };
 }
