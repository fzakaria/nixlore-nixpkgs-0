From: "Quoc-Anh Nguyen" <9426721+imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beads: enable auto update
Date: Fri, 17 Apr 2026 10:55:50 +0000
Message-ID: <510851.patch.2f26255b8777@nixpkgs.nixlore.dev>
In-Reply-To: <510851@nixpkgs.nixlore.dev>
References: <510851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510851/commits/2f26255b87770c3bc7abb4b3a6bb6d070616e296
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beads/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/be/beads/package.nix b/pkgs/by-name/be/beads/package.nix
index 5753dca9de10..46b1e8097bac 100644
--- a/pkgs/by-name/be/beads/package.nix
+++ b/pkgs/by-name/be/beads/package.nix
@@ -85,6 +85,8 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "version";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Lightweight memory system for AI coding agents with graph-based issue tracking";
     homepage = "https://github.com/gastownhall/beads";
