From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.beets-audible: fix uv_build version constraint
Date: Mon, 27 Jul 2026 10:37:10 +0000
Message-ID: <546243.patch.eee9f7857ba5@nixpkgs.nixlore.dev>
In-Reply-To: <546243@nixpkgs.nixlore.dev>
References: <546243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546243/commits/eee9f7857ba5f0f114102fd1267708a2aedbbafd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build, see https://github.com/Neurrone/beets-audible/issues/87
---
 pkgs/development/python-modules/beets-audible/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/beets-audible/default.nix b/pkgs/development/python-modules/beets-audible/default.nix
index aced8946e5cc..92131d28e434 100644
--- a/pkgs/development/python-modules/beets-audible/default.nix
+++ b/pkgs/development/python-modules/beets-audible/default.nix
@@ -30,6 +30,12 @@ buildPythonPackage rec {
     hash = "sha256-u4EbUmUsaCs22QBGaKWzPjz0nzxH/zQBIQ8vsyVHBoE=";
   };
 
+  # https://github.com/Neurrone/beets-audible/issues/87
+  preBuild = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.0,<0.11.0" "uv_build>=0.10.0"
+  '';
+
   build-system = [
     uv-build
   ];
