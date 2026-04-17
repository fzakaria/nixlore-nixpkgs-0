From: "Quoc-Anh Nguyen" <9426721+imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beads: enable auto update
Date: Fri, 17 Apr 2026 11:02:47 +0000
Message-ID: <510854.patch.1158cab619b2@nixpkgs.nixlore.dev>
In-Reply-To: <510854@nixpkgs.nixlore.dev>
References: <510854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510854/commits/1158cab619b234574f03c35a07161d6a9be5c658
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beads/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/be/beads/package.nix b/pkgs/by-name/be/beads/package.nix
index 5753dca9de10..388231d2c499 100644
--- a/pkgs/by-name/be/beads/package.nix
+++ b/pkgs/by-name/be/beads/package.nix
@@ -5,6 +5,7 @@
   dolt,
   fetchFromGitHub,
   gitMinimal,
+  nix-update-script,
   icu,
   installShellFiles,
   makeBinaryWrapper,
@@ -85,6 +86,8 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "version";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Lightweight memory system for AI coding agents with graph-based issue tracking";
     homepage = "https://github.com/gastownhall/beads";
