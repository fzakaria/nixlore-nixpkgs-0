From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: override existing symlink in v1.3+
Date: Thu, 24 Jul 2025 20:11:12 +0000
Message-ID: <428147.patch.feade7e30a49@nixpkgs.nixlore.dev>
In-Reply-To: <428147@nixpkgs.nixlore.dev>
References: <428147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428147/commits/feade7e30a4916df2857bfdf88c4bc76a871c827
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index 02de5e2a9464..80113b2dcb87 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -102,7 +102,7 @@ in
       (oldAttrs.preInstall or "")
       + lib.optionalString hostPlatform.isLinux ''
         mkdir -p bin
-        ln -s ../cursor bin/cursor
+        ln -sf ../cursor bin/cursor
       '';
 
     passthru = (oldAttrs.passthru or { }) // {
