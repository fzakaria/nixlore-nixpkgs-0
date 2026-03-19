From: =?utf-8?q?=C5=81ukasz_Stelmach?= <stlman@poczta.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-generate-config: reorder LUKS and LVM
Date: Thu, 19 Mar 2026 14:07:08 +0000
Message-ID: <501317.patch.963d4663f5ab@nixpkgs.nixlore.dev>
In-Reply-To: <501317@nixpkgs.nixlore.dev>
References: <501317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501317/commits/963d4663f5ab7f22c0bed23d0341d57d89e9cff8
X-GitHub-Login: steelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case the LUKS volume is hosted on an LVM logical volume rather than
being LVM's PV, preLVM needs to be set to false to make LVM run before
cryptsetup during stage 1.
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 1586a09aee5f..bcc9d975cf34 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -557,6 +557,10 @@ EOF
                     my $luksDevice = "  boot.initrd.luks.devices.\"$dmName\".device";
                     if ($fileSystems !~ /^\Q$luksDevice\E/m) {
                         $fileSystems .= "$luksDevice = \"${\(findStableDevPath $slave)}\";\n\n";
+                        $dmUuid = read_file("/sys/class/block/" . basename($slaves[0]) ."/dm/uuid",  err_mode => 'quiet');
+                        if ($dmUuid =~ /^LVM/)
+                          $fileSystems .= "  boot.initrd.luks.devices.\"$dmName\".preLVM = false;\n\n";
+                        }
                     }
                 }
             }
