From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] nixos/kopia: collapse merged serviceConfig attrsets in repo and web services
Date: Fri, 27 Feb 2026 16:46:19 +0000
Message-ID: <494870.patch.2fc1cfc49da3@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/2fc1cfc49da32e11352cd1e356336fee7ef403ed
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops redundant syntax; behaviour unchanged.
---
 nixos/modules/services/backup/kopia/repository-service.nix | 2 --
 nixos/modules/services/backup/kopia/web-service.nix        | 5 +----
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
index 43028de6606b..92fc230c99cd 100644
--- a/nixos/modules/services/backup/kopia/repository-service.nix
+++ b/nixos/modules/services/backup/kopia/repository-service.nix
@@ -526,8 +526,6 @@ in
             RequiresMountsFor = lib.optional (
               backup.repository ? filesystem
             ) backup.repository.filesystem.path;
-          }
-          // {
             RemainAfterExit = true;
             ExecStart = startScript;
             ExecStop = "${kopiaExe} repository disconnect";
diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
index c524376b346d..6828097bf0f3 100644
--- a/nixos/modules/services/backup/kopia/web-service.nix
+++ b/nixos/modules/services/backup/kopia/web-service.nix
@@ -116,7 +116,7 @@ in
           KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
         };
         serviceConfig = {
-          Type = "oneshot";
+          Type = "simple";
           User = backup.user;
           StateDirectory = "kopia/${name}";
           PrivateTmp = true;
@@ -126,9 +126,6 @@ in
             "/var/lib/kopia/${name}"
           ]
           ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
-        }
-        // {
-          Type = "simple";
           Restart = "on-failure";
           RestartSec = 30;
           ExecStart = webScript;
