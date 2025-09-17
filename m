From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.craft-providers: use Incus socket
Date: Wed, 17 Sep 2025 00:12:14 +0000
Message-ID: <443606.patch.5ca58a757bbe@nixpkgs.nixlore.dev>
In-Reply-To: <443606@nixpkgs.nixlore.dev>
References: <443606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443606/commits/5ca58a757bbe7c1ad058e7272766f31fbb788043
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LXD has been removed from nixpkgs unstable due to
lack of maintenance, but the Inxus socket should
be a drop-in replacement.

This commit switches the socket path to the Incus
unix socket.
---
 .../python-modules/craft-providers/default.nix        | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/craft-providers/default.nix b/pkgs/development/python-modules/craft-providers/default.nix
index 3e39d50b2981..3e82158f1609 100644
--- a/pkgs/development/python-modules/craft-providers/default.nix
+++ b/pkgs/development/python-modules/craft-providers/default.nix
@@ -43,7 +43,16 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace craft_providers/lxd/installer.py \
-      --replace-fail "/var/snap/lxd/common/lxd/unix.socket" "/var/lib/lxd/unix.socket"
+      --replace-fail "/var/snap/lxd/common/lxd/unix.socket" "/var/lib/incus/unix.socket" \
+      --replace-fail "/var/lib/lxd/unix.socket" "/var/lib/incus/unix.socket" \
+      --replace-fail 'which("lxd")' 'which("incus")'
+
+    substituteInPlace craft_providers/lxd/lxd.py \
+      --replace-fail 'Path("lxd")' 'Path("incus")' \
+      --replace-fail 'version_string.split()[0]' 'version_string.split()[2]'
+
+    substituteInPlace craft_providers/lxd/lxc.py \
+      --replace-fail 'Path("lxc")' 'Path("incus")'
 
     substituteInPlace craft_providers/__init__.py \
       --replace-fail "dev" "${version}"
