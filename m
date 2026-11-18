From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] mpvScripts.mpv-subtitle-lines: fix updateScript tag prefix
Date: Wed, 18 Nov 2026 18:19:11 +0000
Message-ID: <590018.patch.3e010799a6c6@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/3e010799a6c64a8c20098729ec96f1bbf323e36d
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream tags releases as v<version>, but unstableGitUpdater expects the nearest git tag to start with a digit, so the bot stops with "Last tag 'v1.2.0' does not start with a digit". Set tagPrefix = "v", so the next version is 1.2.0-unstable-DATE. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/mp/mpv/scripts/mpv-subtitle-lines.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-subtitle-lines.nix b/pkgs/by-name/mp/mpv/scripts/mpv-subtitle-lines.nix
index 2e73d31c2bc0..d095ff5cb308 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpv-subtitle-lines.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-subtitle-lines.nix
@@ -16,7 +16,7 @@ buildLua {
     hash = "sha256-m9LHIz/hAOEq0DzHY3Jd1LM1cfxZng6Iaqrug1PfnAE=";
   };
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
     description = "List and search subtitle lines of the selected subtitle track";
