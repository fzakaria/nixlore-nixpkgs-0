From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] gnuradio: drop six
Date: Wed, 07 Oct 2026 13:45:21 +0000
Message-ID: <571327.patch.d9a8bb192289@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/d9a8bb192289869e82a9babee6d117a5ebf5abc8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed every use of six before 3.9.0.0, including the CMake
check for it:

- https://github.com/gnuradio/gnuradio/commit/671b785c3b09769234c43476ae50e3a1ca75df4a
- https://github.com/gnuradio/gnuradio/commit/92c770f19f1bc8f42c57be2483a697195cce9f22
---
 pkgs/applications/radio/gnuradio/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 6f9b25f23e92..28ad66d84986 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -66,7 +66,6 @@ let
       ++ lib.optionals (!(hasFeature "gr-qtgui")) [ icu ];
       pythonNative = with python.pythonOnBuildForHost.pkgs; [
         mako
-        six
       ];
     };
     doxygen = {
@@ -77,7 +76,6 @@ let
       cmakeEnableFlag = "MANPAGES";
     };
     python-support = {
-      pythonRuntime = [ python.pkgs.six ];
       native = [
         python
       ];
