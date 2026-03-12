From: "System administrator" <root@jonquille.jonquille>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] cockpit-zfs: add nix-update-script
Date: Thu, 12 Mar 2026 15:59:44 +0000
Message-ID: <499297.patch.ae21f6c0b8ca@nixpkgs.nixlore.dev>
In-Reply-To: <499297@nixpkgs.nixlore.dev>
References: <499297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499297/commits/ae21f6c0b8ca1baa2c30781c18c8e814a5fa56ff
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-zfs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
index 7bf1b7338b26..cd9ffb2ce03e 100644
--- a/pkgs/by-name/co/cockpit-zfs/package.nix
+++ b/pkgs/by-name/co/cockpit-zfs/package.nix
@@ -13,6 +13,7 @@
   makeWrapper,
   mbuffer,
   msmtp,
+  nix-update-script,
   nodejs,
   openssh,
   samba,
@@ -53,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     yarn-berry.yarnBerryConfigHook
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   passthru.cockpitPath = [
     acl
     bash
