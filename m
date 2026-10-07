From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] gnuradio: drop setuptools from gr-modtool
Date: Wed, 07 Oct 2026 13:45:22 +0000
Message-ID: <571327.patch.1fd442e4ef5e@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/1fd442e4ef5e123293493df7c57e3fd6b62a03ff
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was needed for pkg_resources. Since 3.10.11.0, modtool uses
importlib.metadata and falls back to pkg_resources only on Python < 3.8:

- https://github.com/gnuradio/gnuradio/commit/2996846b6f8206baf584eccc208cf3e828925f11
- https://github.com/gnuradio/gnuradio/commit/8cd6dcd1d3e4985fc04163e50bf755766df7e85d
---
 pkgs/applications/radio/gnuradio/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 28ad66d84986..270d463ae273 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -222,7 +222,6 @@ let
     };
     gr-modtool = {
       pythonRuntime = with python.pkgs; [
-        setuptools
         click
         click-plugins
         pygccxml
