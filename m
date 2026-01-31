From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 15:10:38 +0000
Message-ID: <485596.rc2749663950@nixpkgs.nixlore.dev>
In-Reply-To: <485596.patch.5b59e1717e2c@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev> <485596.patch.5b59e1717e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#discussion_r2749663950
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/act-runner/generic.nix b/nixos/modules/services/continuous-integration/act-runner/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +        hasDocker = config.virtualisation.docker.enable;
> +        hasPodman = config.virtualisation.podman.enable;
> +        hasHostScheme = instance: any (label: hasSuffix ":host" label) instance.labels;
> +      in
> +      {
> +        assertions = [
> +          {
> +            assertion = any tokenXorTokenFile (attrValues cfg.instances);

Unrelated to your changes, but there's a bug here. This only throws, if all the configs are incorrect (in other words it only does NOT throw when there is at least one correct config), it should throw if it finds at least one incorrect config.

Example: this config builds when it should throw instead, because the existing "test" instance is correct, it ignored "test2" being incorrect with both `token` and `tokenFile` set:
```diff
diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 85221a33c9ee..98d9928bd39d 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -72,6 +72,17 @@ let
                 ];
                 tokenFile = "/var/lib/forgejo/runner_token";
               };
+              configuration.services.forgejo-runner.instances."test2" = {
+                enable = true;
+                name = "ci";
+                url = "http://localhost:3000";
+                labels = [
+                  # type ":host" does not depend on docker/podman/lxc
+                  "native:host"
+                ];
+                tokenFile = "/var/lib/forgejo/runner_token";
+                token = "fake-token";
+              };
             };
             specialisation.dump = {
               inheritParentConfig = true;
```
