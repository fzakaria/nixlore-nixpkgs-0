From: "NikitaWolf17" <nikitavbauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] msmp-foxwave: fix plugins path type
Date: Mon, 09 Nov 2026 18:05:57 +0000
Message-ID: <585612.patch.095572bab4ab@nixpkgs.nixlore.dev>
In-Reply-To: <585612@nixpkgs.nixlore.dev>
References: <585612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585612/commits/095572bab4ab07c487f143f6989c0c3155236eca
X-GitHub-Login: NikitaWolf17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msmp-foxwave/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ms/msmp-foxwave/package.nix b/pkgs/by-name/ms/msmp-foxwave/package.nix
index 2aa19bd2cb01..91886ab2531b 100644
--- a/pkgs/by-name/ms/msmp-foxwave/package.nix
+++ b/pkgs/by-name/ms/msmp-foxwave/package.nix
@@ -45,6 +45,11 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-/ZPvM4JfHKyGowin/jn7jDLlyRgA9B2l3uLNAussKAw=";
   };
 
+  postPatch = ''
+    substituteInPlace modules/pluginLoader.py \
+      --replace-fail "self.plugins_dir = " "self.plugins_dir = Path(os.path.expanduser('~/.config/MSMP-Stream/6.0/plugins')) # "
+  '';
+
   dependencies = with python3Packages; [
     pyside6
     pyyaml
