From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: fix segfault on UUID discovery
Date: Thu, 27 Aug 2026 17:22:45 +0000
Message-ID: <557110.patch.83a40a6a22d3@nixpkgs.nixlore.dev>
In-Reply-To: <557110@nixpkgs.nixlore.dev>
References: <557110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557110/commits/83a40a6a22d302dac3c17ed4166fae6615ccca4e
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index e18ccdd4bdcc..72605eee52f6 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -33,6 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./lreadline.patch
+    # https://github.com/bluez/bluez/issues/2282
+    (fetchpatch2 {
+      name = "fix-uuid-discovery-segfault";
+      url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=82af2beafc39510e2c4a439bf44faea711d6503f";
+      hash = "sha256-Zf5J4USdfwKe7DVfivyj2q15LPy2GkUqVUq2tE1bG6M=";
+    })
   ];
 
   buildInputs = [
