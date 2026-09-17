From: "claudiofreitas" <claudiofreitas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: gitea-actions-runner
Date: Thu, 17 Sep 2026 16:26:22 +0000
Message-ID: <564241.c5717785250@nixpkgs.nixlore.dev>
In-Reply-To: <564241@nixpkgs.nixlore.dev>
References: <564241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564241#issuecomment-5717785250
X-GitHub-Login: claudiofreitas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional information:
I've tried to configure a runner passing the created token inside a secret file using age, and when I try to start the service for some reason it can't find the token.

The message on `journalctl` says
```
systemd[1]: gitea-runner-default.service: Scheduled restart job, restart counter is at 1083.
systemd[1]: Starting Gitea Actions Runner...
(hash)-gitea-register-runner-default[2193369]: rm: cannot remove '/var/lib/gitea-runner/default/.runner': No such file or directory
(hash)-gitea-register-runner-default[2193370]: level=warning msg="`register` has been deprecated; declare connections in the runner configuration instead"
(hash)-gitea-register-runner-default[2193370]: level=info msg="Registering runner, arch=amd64, os=linux, version=v13.1.0."
(hash)-gitea-register-runner-default[2193370]: level=warning msg="Runner in user-mode."
(hash)-gitea-register-runner-default[2193370]: level=debug msg="Successfully pinged the Forgejo instance server"
(hash)-gitea-register-runner-default[2193370]: level=error msg="poller: cannot register new runner" error="invalid_argument: runner registration token not found"
(hash)-gitea-register-runner-default[2193370]: Error: Failed to register runner: invalid_argument: runner registration token not found
```
After trying to debug for some time without success, I decided to setup the token inside the `config.yaml` instead as described on https://code.forgejo.org/forgejo/runner/src/commit/7917d26c75dc9ca77aeb0c319b0afc314deaf2f7/internal/pkg/config/config.example.yaml#L242, and commented out the `tokenFile` from the nix configuration, but now I receive a rebuild error:
```
Failed assertions:
       - Instances of gitea-actions-runner can have `token` or `tokenFile`, not both.
```
My nix configuration:
```nix
{pkgs, config, ...}: {
  services.gitea-actions-runner = {
    package = pkgs.forgejo-runner;
    instances.default = {
      enable = true;
      name = "monolith";
      url = "https://redacted.com";
      # Obtaining the path to the runner token file may differ
      # tokenFile should be in format TOKEN=<secret>, since it's EnvironmentFile for systemd
      # tokenFile = config.age.secrets.forgejo_runner_token_file.path; 👈 commented out in favor of settings below 👇
      settings = config.age.secrets.forgejo_runner_config.yaml.path;
      labels = [
        "ubuntu-latest:docker://node:16-bullseye"
        "ubuntu-22.04:docker://node:16-bullseye"
        "ubuntu-20.04:docker://node:16-bullseye"
        "ubuntu-18.04:docker://node:16-buster"
        ## optionally provide native execution on the host:
        # "native:host"
      ];
    };
  };
}
```
My `config.yaml`, only the relevant changes from the default mentioned above from the forgejo-runner repository:
```yaml
# ...
server:
  connections:
    forgejo:
      url: https://redacted.com
      uuid: redacted
      token: redacted
```
---

Based on the report above, would it be possible also to instruct me how I should setup when reading the token from the yaml file?
If it is necessary to open a different ticket, let me know and I open a different one.
