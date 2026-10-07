From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] gnuradio: drop icu
Date: Wed, 07 Oct 2026 13:45:24 +0000
Message-ID: <571327.patch.ba34d5dacc8f@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/ba34d5dacc8fc1f84e915d6ab2f3a9cd5c97f25b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was added in 7690f9a312e49e56b6df443169e5bf2ea420e0a7 to work around
a Boost 1.7x build failure when gr-qtgui is disabled. With boost 1.8x
being the default, this workaround is for sure no longer needed.
---
 pkgs/applications/radio/gnuradio/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 053c234deb66..686d39b1d4d7 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -32,8 +32,6 @@
   libunwind,
   thrift,
   cppzmq,
-  # Needed only if qt-gui is disabled, from some reason
-  icu,
   # GUI related
   gtk3,
   pango,
@@ -60,10 +58,7 @@ let
         boost
         spdlog
         mpir
-      ]
-      # when gr-qtgui is disabled, icu needs to be included, otherwise
-      # building with boost 1.7x fails
-      ++ lib.optionals (!(hasFeature "gr-qtgui")) [ icu ];
+      ];
       pythonNative = with python.pythonOnBuildForHost.pkgs; [
         mako
       ];
