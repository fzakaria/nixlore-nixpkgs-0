From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gitea-actions-runner: nudge users with `forgejo-runner` to `nixos/forgejo-runner`
Date: Thu, 15 Oct 2026 20:46:12 +0000
Message-ID: <574596.patch.0fe8f06799e8@nixpkgs.nixlore.dev>
In-Reply-To: <574596@nixpkgs.nixlore.dev>
References: <574596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574596/commits/0fe8f06799e88599500c184b0f0ecba6880e246b
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emilylange <git@emilylange.de>
---
 doc/release-notes/rl-2611.section.md                       | 2 ++
 .../continuous-integration/gitea-actions-runner.nix        | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ad11ae7c4a3b..428205306995 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -123,6 +123,8 @@
 
 - `landrun` was updated to `0.1.17`, which included breaking changes, reference the [breaking changes](https://github.com/Zouuup/landrun/releases/tag/v0.1.17) section in the `landrun` release notes.
 
+- `services.gitea-actions-runner` is no longer compatible with the `pkgs.forgejo-runner` executable, migrate to `services.forgejo-runner`.
+
 - `gimp2` has been removed due to being unmaintained upstream, and depending on the deprecated GTK2 library. Along with that, all GIMP plugins in the `gimpPlugins` set that only worked with gimp 2.0 have been removed as well.
 
 - `libgdata` has been removed, as it was archived upstream and relied on the insecure libsoup 2.4.
diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 4e1c2e1c5875..35045850bead 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -191,6 +191,13 @@ in
         assertion = wantsContainerRuntime -> hasDocker || hasPodman;
         message = "Label configuration on gitea-actions-runner instance requires either docker or podman.";
       }
+      {
+        assertion = lib.getName cfg.package != "forgejo-runner";
+        message = ''
+          Running forgejo-runner via `services.gitea-actions-runner' is no longer supported.
+          Please use `services.forgejo-runner' instead.
+        '';
+      }
     ];
 
     systemd.services =
