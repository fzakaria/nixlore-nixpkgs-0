From: "Fabian Haas" <29468630+hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: fix unable to reconnect to audio devices
Date: Fri, 06 Nov 2026 13:46:06 +0000
Message-ID: <584022.patch.a94ca65bafc6@nixpkgs.nixlore.dev>
In-Reply-To: <584022@nixpkgs.nixlore.dev>
References: <584022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584022/commits/a94ca65bafc60a973af36a916672d26aad6a4565
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 72605eee52f6..abfcad463a95 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -39,6 +39,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=82af2beafc39510e2c4a439bf44faea711d6503f";
       hash = "sha256-Zf5J4USdfwKe7DVfivyj2q15LPy2GkUqVUq2tE1bG6M=";
     })
+    # https://github.com/bluez/bluez/issues/2285
+    (fetchpatch2 {
+      url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=b7d71e5067856b0daf2f1f73b3fc95483236610e";
+      hash = "sha256-0+YmgVASf+aExTZ/AAvJOEUXNx03ks6n9qRiHX3CCXE=";
+    })
   ];
 
   buildInputs = [
