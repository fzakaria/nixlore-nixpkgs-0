From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gitea-actions-runner: various fixes
Date: Mon, 07 Sep 2026 13:20:54 +0000
Message-ID: <559010.c5571267565@nixpkgs.nixlore.dev>
In-Reply-To: <559010@nixpkgs.nixlore.dev>
References: <559010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559010#issuecomment-5571267565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When rebased against master it fails for me:

```
vm-test-run-gitea-actions-runner> machine # [   27.076547] dhcpcd[775]: eth0: adding route to 10.0.2.0/24
vm-test-run-gitea-actions-runner> machine # [   27.079608] dhcpcd[775]: eth0: adding default route via 10.0.2.2
vm-test-run-gitea-actions-runner> machine # [   27.264196] systemd[1]: Started DHCP Client.
vm-test-run-gitea-actions-runner> machine # [   27.267737] systemd[1]: Reached target Network is Online.
vm-test-run-gitea-actions-runner> machine # [   27.276413] systemd[1]: Starting Gitea Actions Runner...
vm-test-run-gitea-actions-runner> machine # [   27.282906] systemd[1]: Starting Gitea Actions Runner...
vm-test-run-gitea-actions-runner> machine # [   27.317487] (mg675rsncjqhzy4xs6dx9l32ixzym07g-gitea-register-runner-host)[920]: gitea-runner-host.service: Failed to set up credentials: No such file or directory
vm-test-run-gitea-actions-runner> machine # [   27.326759] (mg675rsncjqhzy4xs6dx9l32ixzym07g-gitea-register-runner-host)[920]: gitea-runner-host.service: Failed at step CREDENTIALS spawning /nix/store/mg675rsncjqhzy4xs6dx9l32ixzym07g-gitea-register-runner-host: No such file or directory
vm-test-run-gitea-actions-runner> machine # [   27.335529] systemd[1]: gitea-runner-host.service: Control process exited, code=exited, status=243/CREDENTIALS
vm-test-run-gitea-actions-runner> machine # [   27.340661] systemd[1]: gitea-runner-host.service: Failed with result 'exit-code'.
vm-test-run-gitea-actions-runner> machine # [   27.343561] systemd[1]: Failed to start Gitea Actions Runner.
vm-test-run-gitea-actions-runner> machine # [   27.350205] (593vslxxawqpa0wd8cdfilbmk0rj8h5m-gitea-register-runner-podman)[921]: gitea-runner-podman.service: Failed to set up credentials: No such file or directory
vm-test-run-gitea-actions-runner> machine # [   27.355710] (593vslxxawqpa0wd8cdfilbmk0rj8h5m-gitea-register-runner-podman)[921]: gitea-runner-podman.service: Failed at step CREDENTIALS spawning /nix/store/593vslxxawqpa0wd8cdfilbmk0rj8h5m-gitea-register-runner-podman: No such file or directory
vm-test-run-gitea-actions-runner> machine # [   27.370647] systemd[1]: gitea-runner-podman.service: Control process exited, code=exited, status=243/CREDENTIALS
vm-test-run-gitea-actions-runner> machine # [   27.378354] systemd[1]: gitea-runner-podman.service: Failed with result 'exit-code'.
vm-test-run-gitea-actions-runner> machine # [   27.385124] systemd[1]: Failed to start Gitea Actions Runner.
vm-test-run-gitea-actions-runner> machine # [   29.460754] systemd[1]: gitea-runner-podman.service: Scheduled restart job, restart counter is at 1.
vm-test-run-gitea-actions-runner> machine # [   29.467683] systemd[1]: gitea-runner-host.service: Scheduled restart job, restart counter is at 1.
vm-test-run-gitea-actions-runner> machine # [   29.473738] systemd[1]: Starting Gitea Actions Runner...
vm-test-run-gitea-actions-runner> machine # [   29.487847] systemd[1]: Starting Gitea Actions Runner...
vm-test-run-gitea-actions-runner> machine # [   29.562478] (mg675rsncjqhzy4xs6dx9l32ixzym07g-gitea-register-runner-host)[938]: gitea-runner-host.service: Failed to set up credentials: No such file or directory
vm-test-run-gitea-actions-runner> machine # [   29.569561] (mg675rsncjqhzy4xs6dx9l32ixzym07g-gitea-register-runner-host)[938]: gitea-runner-host.service: Failed at step CREDENTIALS spawning /nix/store/mg675rsncjqhzy4xs6dx9l32ixzym07g-gitea-register-runner-host: No such file or directory
vm-test-run-gitea-actions-runner> machine # [   29.578360] systemd[1]: gitea-runner-host.service: Control process exited, code=exited, status=243/CREDENTIALS
vm-test-run-gitea-actions-runner> machine # [   29.586197] systemd[1]: gitea-runner-host.service: Failed with result 'exit-code'.
vm-test-run-gitea-actions-runner> machine # [   29.589343] systemd[1]: Failed to start Gitea Actions Runner.
vm-test-run-gitea-actions-runner> machine # [   29.593597] (593vslxxawqpa0wd8cdfilbmk0rj8h5m-gitea-register-runner-podman)[939]: gitea-runner-podman.service: Failed to set up credentials: No such file or directory
vm-test-run-gitea-actions-runner> machine # [   29.599450] (593vslxxawqpa0wd8cdfilbmk0rj8h5m-gitea-register-runner-podman)[939]: gitea-runner-podman.service: Failed at step CREDENTIALS spawning /nix/store/593vslxxawqpa0wd8cdfilbmk0rj8h5m-gitea-register-runner-podman: No such file or directory
vm-test-run-gitea-actions-runner> machine # [   29.608477] systemd[1]: gitea-runner-podman.service: Control process exited, code=exited, status=243/CREDENTIALS
vm-test-run-gitea-actions-runner> machine # [   29.613928] systemd[1]: gitea-runner-podman.service: Failed with result 'exit-code'.
vm-test-run-gitea-actions-runner> machine # [   29.618490] systemd[1]: Failed to start Gitea Actions Runner.
```
