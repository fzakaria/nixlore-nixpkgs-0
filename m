From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcpreplay: Fix build after splitting libpcap to multiple outputs
Date: Thu, 11 Sep 2025 14:20:40 +0000
Message-ID: <442048.patch.d0a565c182d4@nixpkgs.nixlore.dev>
In-Reply-To: <442048@nixpkgs.nixlore.dev>
References: <442048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442048/commits/d0a565c182d42f0eecb1b88f83b2a5516ed88989
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure file of tcpreplay expects that libpcap header files and
libraries share the same prefix. Since [1] this is no longer true so
we have to patch the configure script.

[1]: https://github.com/NixOS/nixpkgs/pull/429972/commits/da89a2d075f2279a09585c1b217b8f7382817339
---
 pkgs/by-name/tc/tcpreplay/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tc/tcpreplay/package.nix b/pkgs/by-name/tc/tcpreplay/package.nix
index 00a0f7d429a0..333293121a57 100644
--- a/pkgs/by-name/tc/tcpreplay/package.nix
+++ b/pkgs/by-name/tc/tcpreplay/package.nix
@@ -17,6 +17,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libpcap ];
 
+  # Allow having different prefix for header files (default output
+  # "out") and libraries ("lib" output)
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail 'ls ''${testdir}/$dir/libpcap' 'ls ${lib.getLib libpcap}/$dir/libpcap'
+  '';
+
   configureFlags = [
     "--disable-local-libopts"
     "--disable-libopts-install"
