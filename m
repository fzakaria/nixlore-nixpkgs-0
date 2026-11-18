From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] python3Packages.nftables: disable updateScript
Date: Wed, 18 Nov 2026 17:49:02 +0000
Message-ID: <590011.patch.d0036c8bf8ac@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/d0036c8bf8ac9ef6896df06c211ff55ae55bea75
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version and src come from nftables, so the default nix-update script on this package fails and cannot update it. It is updated with nftables. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/by-name/nf/nftables/python.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nf/nftables/python.nix b/pkgs/by-name/nf/nftables/python.nix
index 3208d4d88ee0..fc8a1eab12dc 100644
--- a/pkgs/by-name/nf/nftables/python.nix
+++ b/pkgs/by-name/nf/nftables/python.nix
@@ -24,6 +24,9 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "nftables" ];
 
+  # The version and src come from nftables, nix-update on this package cannot update them
+  passthru.updateScript = null;
+
   meta = {
     inherit (nftables.meta)
       description
