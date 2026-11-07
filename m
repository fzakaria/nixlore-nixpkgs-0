From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns-recursor: didn't capture build depends into binary
Date: Sat, 07 Nov 2026 13:14:37 +0000
Message-ID: <584479.patch.5d1ce30f1df8@nixpkgs.nixlore.dev>
In-Reply-To: <584479@nixpkgs.nixlore.dev>
References: <584479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584479/commits/5d1ce30f1df87061f594589af94bf1ef6b087f30
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/pd/pdns-recursor/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
index 2f715593fec2..8cede1228e0b 100644
--- a/pkgs/by-name/pd/pdns-recursor/package.nix
+++ b/pkgs/by-name/pd/pdns-recursor/package.nix
@@ -65,6 +65,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail '$ac_configure_args' "" \
+      --replace-fail '$pdns_configure_args' ""
+  '';
+
   passthru.tests = {
     inherit (nixosTests) pdns-recursor ncdns;
   };
