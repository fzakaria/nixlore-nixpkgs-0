From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpcap: move bluez to buildInputs
Date: Wed, 28 Jan 2026 12:04:20 +0000
Message-ID: <484708.patch.9727147b45cd@nixpkgs.nixlore.dev>
In-Reply-To: <484708@nixpkgs.nixlore.dev>
References: <484708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484708/commits/9727147b45cdef6a3b51a969ab7e49147d9e61a0
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpcap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libpcap/package.nix b/pkgs/by-name/li/libpcap/package.nix
index 55573a77c7e2..4595ffd4bdeb 100644
--- a/pkgs/by-name/li/libpcap/package.nix
+++ b/pkgs/by-name/li/libpcap/package.nix
@@ -46,14 +46,14 @@ stdenv.mkDerivation rec {
     bash
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ libnl ]
-  ++ lib.optionals withRemote [ libxcrypt ];
+  ++ lib.optionals withRemote [ libxcrypt ]
+  ++ lib.optionals withBluez [ bluez ];
 
   nativeBuildInputs = [
     flex
     bison
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ]
-  ++ lib.optionals withBluez [ bluez.dev ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
   # We need to force the autodetection because detection doesn't
   # work in pure build environments.
