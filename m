From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipa: Exclude common virtual interfaces from dyndns defaults
Date: Thu, 23 Apr 2026 15:34:07 +0000
Message-ID: <512816.patch.51d7f40ca914@nixpkgs.nixlore.dev>
In-Reply-To: <512816@nixpkgs.nixlore.dev>
References: <512816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512816/commits/51d7f40ca91480a50fd465a6a4cefb964e7ee34c
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #512743
---
 nixos/modules/security/ipa.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index 71406d28cb12..539c92ad5515 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -131,8 +131,12 @@ in
         interface = lib.mkOption {
           type = lib.types.str;
           example = "eth0";
-          default = "*";
-          description = "Network interface to perform hostname updates through.";
+          default = "!docker0, !podman0, !veth*, *";
+          description = ''
+            Network interface or list of interfaces whose IP addresses should be
+            used for dynamic DNS updates. See `man sssd-ipa` for a full
+            explanation of the dyndns_iface option.
+          '';
         };
       };
 
