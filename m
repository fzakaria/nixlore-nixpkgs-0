From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitlbee-steam: fix build with GCC 15
Date: Thu, 07 May 2026 06:04:34 +0000
Message-ID: <517550.patch.150072101be0@nixpkgs.nixlore.dev>
In-Reply-To: <517550@nixpkgs.nixlore.dev>
References: <517550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517550/commits/150072101be02b59227c997541ccc8d8a7444a53
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitlbee-steam/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bi/bitlbee-steam/package.nix b/pkgs/by-name/bi/bitlbee-steam/package.nix
index 54506265176c..236dfee032be 100644
--- a/pkgs/by-name/bi/bitlbee-steam/package.nix
+++ b/pkgs/by-name/bi/bitlbee-steam/package.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./autogen.sh
   '';
 
+  # Source uses `bool` as a variable name, reserved in C23.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   meta = {
     description = "Steam protocol plugin for BitlBee";
 
