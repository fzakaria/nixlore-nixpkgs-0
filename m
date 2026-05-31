From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: fix clevis ZFS tests
Date: Sun, 31 May 2026 11:28:33 +0000
Message-ID: <526302.patch.dd0e79a00269@nixpkgs.nixlore.dev>
In-Reply-To: <526302@nixpkgs.nixlore.dev>
References: <526302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526302/commits/dd0e79a00269dec86fe6a28d8512a22667e543fc
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to c5feb3c42401 / #525613, which fixed zfsroot and
separateBootZfs after a2e55e31d6b flipped the default of
boot.zfs.forceImportRoot to false, but missed the clevis ZFS tests.
Without a matching hostId on the installer side, the target refuses to
import the pool ("pool was previously in use from another system").
---
 nixos/tests/installer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 531d075d75cf..3d6cb2881dba 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1118,6 +1118,7 @@ let
         enableOCR = fallback;
         extraInstallerConfig = {
           boot.supportedFilesystems = [ "zfs" ];
+          networking.hostId = "00000000";
           environment.systemPackages = with pkgs; [ clevis ];
         };
         createPartitions = ''
