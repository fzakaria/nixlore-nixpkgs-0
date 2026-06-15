From: "Marian Hammer" <marian.hammer@meetwise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/gitlab-runner: add outputLimit option
Date: Mon, 15 Jun 2026 10:48:04 +0000
Message-ID: <531946.patch.83cb12efbd3f@nixpkgs.nixlore.dev>
In-Reply-To: <531946@nixpkgs.nixlore.dev>
References: <531946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531946/commits/83cb12efbd3fd9af852b7ec301dd388c8b5904a2
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how much of the buildlog is captured before it gets truncated, default is 4MB which may not be enough for large builds
---
 .../continuous-integration/gitlab-runner/runner.nix       | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
index cc96d1373f56..dd3935c5749b 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
@@ -161,6 +161,7 @@ let
                       ++ service.registrationFlags
                       ++ optional (service.buildsDir != null) "--builds-dir ${service.buildsDir}"
                       ++ optional (service.cloneUrl != null) "--clone-url ${service.cloneUrl}"
+                      ++ optional (service.outputLimit != null) "--output-limit ${toString service.outputLimit}"
                       ++ optional (
                         service.preGetSourcesScript != null
                       ) "--pre-get-sources-script ${service.preGetSourcesScript}"
@@ -578,6 +579,13 @@ in
                 Whitelist allowed privileged services.
               '';
             };
+            outputLimit = mkOption {
+              type = types.nullOr types.int;
+              default = null;
+              description = ''
+                Maximum build log size in kilobytes. Default is 4096 (4 MB).
+              '';
+            };
             preGetSourcesScript = mkOption {
               type = types.nullOr (types.either types.str types.path);
               default = null;
