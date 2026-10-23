From: "Popax21" <popax@popax21.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osu-lazer-bin: drop EGL bwrap override
Date: Fri, 23 Oct 2026 20:41:15 +0000
Message-ID: <578041.patch.eae1a75aee18@nixpkgs.nixlore.dev>
In-Reply-To: <578041@nixpkgs.nixlore.dev>
References: <578041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578041/commits/eae1a75aee18235ada04893a212153fd9de40922
X-GitHub-Login: Popax21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts #462052 in favor of a more generic fix in `buildFHSEnv`.
---
 pkgs/by-name/os/osu-lazer-bin/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
index 8f19305cc174..8aeda1cf114a 100644
--- a/pkgs/by-name/os/osu-lazer-bin/package.nix
+++ b/pkgs/by-name/os/osu-lazer-bin/package.nix
@@ -85,11 +85,6 @@ else
 
     extraPkgs = pkgs: with pkgs; [ icu ];
 
-    # fix OpenGL renderer on nvidia + wayland
-    extraBwrapArgs = [
-      "--ro-bind-try /etc/egl/egl_external_platform.d /etc/egl/egl_external_platform.d"
-    ];
-
     extraInstallCommands = ''
       . ${makeWrapper}/nix-support/setup-hook
       mv -v $out/bin/${pname} $out/bin/osu!
