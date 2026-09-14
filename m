From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/github-runners: unset BindPaths
Date: Mon, 14 Sep 2026 19:06:08 +0000
Message-ID: <563297.patch.f3738cd9df16@nixpkgs.nixlore.dev>
In-Reply-To: <563297@nixpkgs.nixlore.dev>
References: <563297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563297/commits/f3738cd9df164116454d0e413bce9a3b5230c6e3
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md               | 2 ++
 .../services/continuous-integration/github-runner/service.nix   | 2 --
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c03297bd62bd..91835b92398a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -185,6 +185,8 @@
 
 - `services.pid-fan-controller` no longer provides deep configuration rewriting and adheres now fully to RFC42.
 
+- `services.github-runners` no longer sets `BindPaths` by default when `workDir` is set.
+
 - `strongSwan` has been updated to 6.1.0, which defaults to only accepts IKEv2 connections as responder.
 
 - The `extraArgs` and `check` arguments to `nixos/lib/eval-config.nix` (and therefore to `lib.nixosSystem`) have been removed after being deprecated with a warning since 2021. Passing them is now an evaluation error. Instead of `extraArgs`, set `config._module.args`; instead of `check = false`, set `config._module.check = false`. The `extraArgs` attribute on the resulting configuration has been removed as well.
diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index 1b2bed98e23a..68f2cba8d2fc 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -455,8 +455,6 @@
               "AF_NETLINK"
             ];
 
-            BindPaths = lib.optionals (cfg.workDir != null) [ cfg.workDir ];
-
             # Needs network access
             PrivateNetwork = lib.mkDefault false;
             # Cannot be true due to Node
