From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mattermost: use GH releases for updates
Date: Mon, 20 Apr 2026 00:38:51 +0000
Message-ID: <511608.patch.0149f4a82108@nixpkgs.nixlore.dev>
In-Reply-To: <511608@nixpkgs.nixlore.dev>
References: <511608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511608/commits/0149f4a82108f5979baaa855f9f2ce63e93c03ef
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e35c1c8a60b636a4233e1143390d415a2fe204c6)
---
 pkgs/by-name/ma/mattermost/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index 2b77f7c1515e..5fd9808872f1 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -194,6 +194,7 @@ buildMattermost rec {
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [
+        "--use-github-releases"
         "--version-regex"
         versionInfo.regex
       ]
