From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] ovn: give ovn-ctl a writable state directory
Date: Fri, 25 Sep 2026 02:37:36 +0000
Message-ID: <566699.patch.630cbae8bd71@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/630cbae8bd71148afc9951391706f42f8e93fb38
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ovn-ctl creates its runtime subdirectory beneath OVN_SYSCONFDIR.
Default it to /var/lib so startup does not write into the Nix store.

The OVN module added in subsequent commits starts services through
ovn-ctl and needs this writable state directory.

Assisted-by: Codex, gpt-5.6-sol high
---
 pkgs/by-name/ov/ovn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index aed9335f2fe0..952e5d443953 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -155,7 +155,9 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -vp $out/share/openvswitch/scripts
     ln -s ${openvswitch}/share/openvswitch/scripts/ovs-lib $out/share/openvswitch/scripts/ovs-lib
 
+    # ovn-ctl creates $OVN_SYSCONFDIR/ovn at runtime.
     wrapProgram $out/share/ovn/scripts/ovn-ctl \
+      --set-default OVN_SYSCONFDIR /var/lib \
       --prefix PATH : ${
         lib.makeBinPath [
           openvswitch
