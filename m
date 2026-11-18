From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] dublin-traceroute: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:19:01 +0000
Message-ID: <590018.patch.d11e9676bd13@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/d11e9676bd1386984f10d8f6ec1112b2a6a40347
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstableGitUpdater uses the nearest git tag as the version prefix and fails unless it starts with a digit. The release tags are v-prefixed (v1.2.3), so the bot stops with "Last tag 'v1.2.3' does not start with a digit". Pass tagPrefix = "v". No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/du/dublin-traceroute/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/dublin-traceroute/package.nix b/pkgs/by-name/du/dublin-traceroute/package.nix
index 75410da09849..091cf8f902db 100644
--- a/pkgs/by-name/du/dublin-traceroute/package.nix
+++ b/pkgs/by-name/du/dublin-traceroute/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
 
   passthru = {
     # 0.4.2 was tagged in 2017
-    updateScript = unstableGitUpdater { };
+    updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
     tests = {
       inherit (nixosTests) dublin-traceroute;
