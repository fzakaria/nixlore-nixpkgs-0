From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio-chrootenv: add cmake, ninja, wheel, virtualenv
Date: Thu, 09 Apr 2026 04:48:18 +0000
Message-ID: <508179.patch.e01a584a0ff4@nixpkgs.nixlore.dev>
In-Reply-To: <508179@nixpkgs.nixlore.dev>
References: <508179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508179/commits/e01a584a0ff478d4353107588d3a7562d60025bf
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

esp-idf and Zephyr create Python venvs during builds and need these
tools. Without them, framework builds fail with 'No module named pip'.

Fixes: https://github.com/NixOS/nixpkgs/issues/133185
---
 pkgs/by-name/pl/platformio-chrootenv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pl/platformio-chrootenv/package.nix b/pkgs/by-name/pl/platformio-chrootenv/package.nix
index edec21cc2322..6e9b2710320c 100644
--- a/pkgs/by-name/pl/platformio-chrootenv/package.nix
+++ b/pkgs/by-name/pl/platformio-chrootenv/package.nix
@@ -17,11 +17,18 @@ let
       xdg-user-dirs
       ncurses
       udev
+      # Required for esp-idf and other frameworks that manage their own
+      # Python virtual environments during the build process.
+      # See: https://github.com/NixOS/nixpkgs/issues/133185
+      cmake
+      ninja
     ])
     ++ (with python.pkgs; [
       python
       setuptools
       pip
+      wheel
+      virtualenv
       bottle
     ]);
 
