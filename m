From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorrent-rasterbar-1_2_x: fix python bindings install with setuptools 83
Date: Mon, 09 Nov 2026 16:42:00 +0000
Message-ID: <585567.patch.078e4026b840@nixpkgs.nixlore.dev>
In-Reply-To: <585567@nixpkgs.nixlore.dev>
References: <585567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585567/commits/078e4026b840335ad6c63b4bc99cef0dc918f070
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
index 000737d70b51..31257990f36d 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
+  env.SETUPTOOLS_USE_DISTUTILS = "stdlib";
+
   nativeBuildInputs = [
     autoreconfHook
     boost-build
