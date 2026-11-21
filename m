From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tor: bind DataDirectory outside /var/lib/tor
Date: Sat, 21 Nov 2026 13:47:17 +0000
Message-ID: <591322.patch.8a746a74d0f6@nixpkgs.nixlore.dev>
In-Reply-To: <591322@nixpkgs.nixlore.dev>
References: <591322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591322/commits/8a746a74d0f6155823d15081cfff00b59fd5ddc4
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/security/tor.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 14a79e2ff7ad..ba253928b13a 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -1449,6 +1449,13 @@ in
         RootDirectoryStartOnly = true;
         #InaccessiblePaths = [ "-+${runDir}/root" ];
         UMask = "0066";
+        # The daemon runs in RootDirectory, which holds only the StateDirectory paths
+        # and the binds below, so a DataDirectory outside stateDir must be bound in.
+        BindPaths = lib.optional (
+          cfg.settings.DataDirectory != null
+          && cfg.settings.DataDirectory != stateDir
+          && !lib.hasPrefix "${stateDir}/" cfg.settings.DataDirectory
+        ) cfg.settings.DataDirectory;
         BindReadOnlyPaths = [
           "/etc"
         ]
