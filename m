From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/36] nixos/getty: pass --issue-file explicitly
Date: Thu, 30 Apr 2026 11:37:29 +0000
Message-ID: <515038.patch.1b68f40be103@nixpkgs.nixlore.dev>
In-Reply-To: <515038@nixpkgs.nixlore.dev>
References: <515038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515038/commits/1b68f40be1038282036247c6c847ae731d81ab6b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

util-linux 2.42 switched agetty's default issue-file lookup from a
hardcoded "/etc/issue" to ${sysconfdir}, which is $out/etc in nixpkgs,
so the greeting is no longer found.

Point agetty at the real paths explicitly. The list matches what 2.41
searched. Placed before extraArgs so users can still override it.

This is a non-mass-rebuild stopgap until util-linux is built with
--sysconfdir=/etc on staging.

Fixes #514060
---
 nixos/modules/services/ttys/getty.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index f33a4edd2d66..35759716e08b 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -13,6 +13,8 @@ let
   baseArgs = [
     "--login-program"
     "${cfg.loginProgram}"
+    "--issue-file"
+    "/etc/issue:/etc/issue.d:/run/issue:/run/issue.d"
   ]
   ++ optionals (cfg.autologinUser != null && !cfg.autologinOnce) [
     "--autologin"
