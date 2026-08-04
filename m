From: "dniku" <spinner_eardrum721@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deluge: fix generic launcher without setuptools
Date: Tue, 04 Aug 2026 09:30:51 +0000
Message-ID: <549078.patch.ea0a307e2257@nixpkgs.nixlore.dev>
In-Reply-To: <549078@nixpkgs.nixlore.dev>
References: <549078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549078/commits/ea0a307e22574e946987cfbb27ae76df021ed146
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generic deluge launcher fails because pkg_resources tries to resolve the setuptools distribution, which is no longer available at runtime. Backport the upstream change to use importlib for UI entry points.

https://github.com/deluge-torrent/deluge/pull/501

Assisted-by: OpenAI Codex (gpt-5.6-sol-xhigh)
---
 pkgs/applications/networking/p2p/deluge/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 5c196c423b4a..6f2dbda9f6f1 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch,
   fetchurl,
   intltool,
   libtorrent-rasterbar-2_0_x,
@@ -33,6 +34,11 @@ let
       patches = [
         # https://github.com/deluge-torrent/deluge/pull/514
         ./replace-pyopenssl-certificate-generation.patch
+        (fetchpatch {
+          name = "deluge-use-importlib-for-ui-entrypoints.patch";
+          url = "https://github.com/deluge-torrent/deluge/commit/1a031d00094d4613667bcaadae57b548b7e1413b.patch";
+          hash = "sha256-KfACbRs1yVr5PsRrXLp/RD8YT3Ow71bvuPZyKMDRmOA=";
+        })
       ];
 
       propagatedBuildInputs =
