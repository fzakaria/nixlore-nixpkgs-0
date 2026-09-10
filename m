From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitea-actions-runner: warn about incompatibility if forgejo-runner package is used
Date: Thu, 10 Sep 2026 21:29:18 +0000
Message-ID: <561999.patch.a21d109fbfa8@nixpkgs.nixlore.dev>
In-Reply-To: <561999@nixpkgs.nixlore.dev>
References: <561999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561999/commits/a21d109fbfa8ba27f9fd773b2413c24d8cb4a02f
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emilylange <git@emilylange.de>
---
 .../continuous-integration/gitea-actions-runner.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 4e1c2e1c5875..22cc1430017d 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -193,6 +193,13 @@ in
       }
     ];
 
+    warnings = lib.optionals (lib.getName cfg.package == "forgejo-runner") [
+      ''
+        Running forgejo-runner via `services.gitea-actions-runner' is no longer supported.
+        Please use `services.forgejo-runner' instead.
+      ''
+    ];
+
     systemd.services =
       let
         mkRunnerService =
