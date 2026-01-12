From: "korfuri" <korfuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 18.5.0 -> 18.8.0
Date: Mon, 12 Jan 2026 16:59:50 +0000
Message-ID: <467153.c3739550990@nixpkgs.nixlore.dev>
In-Reply-To: <467153@nixpkgs.nixlore.dev>
References: <467153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467153#issuecomment-3739550990
X-GitHub-Login: korfuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this would resolve an incompatibility on staging: docker is at version 29.1.3 which rejects connections from API versions under 1.44. The docker client packaged in Gitlab runner's clear-docker-cache only speaks API version 1.41. So Nixos configurations with `services.gitlab-runner.clear-docker-cache.enable = true` have this service failing with:

```
Jan 12 00:00:06 indri systemd[1]: Starting Prune gitlab-runner docker resources...
Jan 12 00:00:06 indri gitlab-runner-clear-docker-cache-start[215916]: Check and remove all unused containers (both dangling and unreferenced) including volumes.
Jan 12 00:00:06 indri gitlab-runner-clear-docker-cache-start[215916]: ------------------------------------------------------------------------------------------
Jan 12 00:00:06 indri gitlab-runner-clear-docker-cache-start[215975]: Error response from daemon: client version 1.41 is too old. Minimum supported API version is 1.44, please upgrade your client to a newer version
Jan 12 00:00:06 indri systemd[1]: gitlab-runner-clear-docker-cache.service: Main process exited, code=exited, status=1/FAILURE
Jan 12 00:00:06 indri systemd[1]: gitlab-runner-clear-docker-cache.service: Failed with result 'exit-code'.
Jan 12 00:00:06 indri systemd[1]: Failed to start Prune gitlab-runner docker resources.
```

18.7 features the fix per https://gitlab.com/gitlab-org/gitlab-runner/-/issues/39117
