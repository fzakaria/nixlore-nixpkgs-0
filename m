From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/profiles: disable lvm resize helper in bashless profile
Date: Tue, 24 Mar 2026 12:49:17 +0000
Message-ID: <503040.patch.b2abc2a2fd97@nixpkgs.nixlore.dev>
In-Reply-To: <503040@nixpkgs.nixlore.dev>
References: <503040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503040/commits/b2abc2a2fd97a73f35c39dd42f459fa553750ea8
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/bashless.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/profiles/bashless.nix b/nixos/modules/profiles/bashless.nix
index 572f665bfede..501563b97b3d 100644
--- a/nixos/modules/profiles/bashless.nix
+++ b/nixos/modules/profiles/bashless.nix
@@ -35,6 +35,8 @@
   users.manageLingering = lib.mkDefault false;
   # Relies on the gzip command which depends on bash
   services.logrotate.enable = lib.mkDefault false;
+  # The resize helper pulls in bash
+  services.lvm.resizeHelper.enable = false;
 
   # Check that the system does not contain a Nix store path that contains the
   # string "bash".
