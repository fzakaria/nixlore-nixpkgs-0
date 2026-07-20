From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Mon, 20 Jul 2026 19:25:38 +0000
Message-ID: <529621.rc3616962442@nixpkgs.nixlore.dev>
In-Reply-To: <529621.rc3508195326@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.rc3508195326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3616962442
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,476 @@
> [...]
> +                    and nothing else.
> +
> +                 5. Rename `${options.tokenFile}' to `${options.secrets}.server.connections.default.token_url'.
> +              '')
> +            ];
> +
> +            config = {
> +              assertions = [

Sure, why not. Implemented in latest force-push:

```diff
diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
index aa270dfc6806..83632285476c 100644
--- a/nixos/modules/services/continuous-integration/forgejo-runner.nix
+++ b/nixos/modules/services/continuous-integration/forgejo-runner.nix
@@ -150,6 +150,12 @@ in
                     `${options.runtimes.podman}' to dismiss this assertion.
                   '';
                 }
+                {
+                  assertion = config.settings.server.connections != { };
+                  message = ''
+                    The option `${options.settings}.server.connections' requires at least one connection.
+                  '';
+                }
               ]
               ++ (foldlAttrs (
                 assertions: _: connection:
```
