From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lirc: remove no-op python version substitution
Date: Sun, 22 Feb 2026 11:32:31 +0000
Message-ID: <493000.patch.857112847dcc@nixpkgs.nixlore.dev>
In-Reply-To: <493000@nixpkgs.nixlore.dev>
References: <493000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493000/commits/857112847dcc050fb965df5080f0380ce2732142
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lirc/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/li/lirc/package.nix b/pkgs/by-name/li/lirc/package.nix
index 730b003723a3..b9d12af30311 100644
--- a/pkgs/by-name/li/lirc/package.nix
+++ b/pkgs/by-name/li/lirc/package.nix
@@ -65,10 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Pull fix for new pyyaml pending upstream inclusion
     #   https://sourceforge.net/p/lirc/git/merge-requests/39/
     substituteInPlace python-pkg/lirc/database.py --replace 'yaml.load(' 'yaml.safe_load('
-
-    # cant import '/build/lirc-0.10.1/python-pkg/lirc/_client.so' while cross-compiling to check the version
-    substituteInPlace python-pkg/setup.py \
-      --replace "VERSION='0.0.0'" "VERSION='${finalAttrs.version}'"
   '';
 
   preConfigure = ''
