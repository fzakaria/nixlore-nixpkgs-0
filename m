From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab-runner: domain change isn't propagated to runner's state
Date: Mon, 13 Oct 2025 11:06:46 +0000
Message-ID: <451637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451637
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Description

Given a gitlab-runner configuration like this:
```nix
{
  sops.templates = {
    gitlab-runner-env = {
      content = ''
        CI_SERVER_URL=https://git.<REDACTED>
        CI_SERVER_TOKEN=${config.sops.placeholder.gitlab-runner-registration-token}
      '';
      restartUnits = [ "gitlab-runner.service" ];
    };
  };

  services.gitlab-runner = {
    enable = true;
    clear-docker-cache.enable = true;
    gracefulTermination = true;
    gracefulTimeout = "infinity";
    settings = {
      inherit concurrent;
      listen_address = "[::]:${toString metricsPort}";
      feature_flags = {
        FF_ENABLE_JOB_CLEANUP = true;
        FF_SCRIPT_SECTIONS = true;
      };
    };
    services = {
      docker = {
        authenticationTokenConfigFile = config.sops.templates.gitlab-runner-env.path;
        dockerImage = "alpine";
        dockerVolumes = [
          "/var/run/docker.sock:/var/run/docker.sock:z"
        ];
        dockerPullPolicy = "if-not-present";
        registrationFlags = [
          "--docker-allowed-pull-policies always"
          "--docker-allowed-pull-policies never"
          "--docker-allowed-pull-policies if-not-present"
          "--docker-memory ${memoryPerContainer}G"
        ];
        environmentVariables = {
          FF_NETWORK_PER_BUILD = "1";
        };
      };
    };
  };
}
```
We observed that changing the `CI_SERVER_URL` isn't sufficient when migrating the GitLab the runner is used at to a new domain.

The fix for us was to

* `rm /var/lib/private/gitlab-runner/.gitlab-runner/config.toml`
* `systemctl restart gitlab-runner`

#### Logs

Relevant logs:
```
Runtime platform                                  arch=amd64 os=linux pid=2534131 revision=v18.3.0 version=18.3.0
Running in system-mode.

Waiting before making the next call               context=ratelimit-requester-gitlab-request duration=15m0s method=POST url=https://git.<OLD URL>/api/v4/runners/verify
```
The runner was hanging on the last line until a restart was triggered.

#### Expected behavior

I'd expect that updating `CI_SERVER_URL` is sufficient for gitlab-runner to get up and accept jobs again after a domain migration.

#### Further information

The nixpkgs revision involved at the time was ab0f360 (nixos-unstable).

cc @NixOS/gitlab @felschr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451637
