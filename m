From: "martinholters" <martinholters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: Revert nvidia container runtime to fix broken `--gpus all` support on NixOS 25.11
Date: Fri, 30 Jan 2026 09:31:14 +0000
Message-ID: <485166.c3822745849@nixpkgs.nixlore.dev>
In-Reply-To: <485166@nixpkgs.nixlore.dev>
References: <485166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485166#issuecomment-3822745849
X-GitHub-Login: martinholters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a system with nixos-25.11 where `--device=nvidia.com/gpu=all` works but `--gpu all` fails as described in #467809. Adding `hardware.nvidia-container-toolkit.package = [pkgs from this PR].nvidia-container-toolkit`, I indeed get `--gpu all`to work, yay. But now using `--device=nvidia.com/gpu=all`, I end up with
```
docker: Error response from daemon: CDI device injection failed: unresolvable CDI devices nvidia.com/gpu=all
```
Could someone cross-check whether that's some quirk of my system (totally possible) or a general problem of this PR?

EDIT:
With this PR I see
```
systemd[1]: Starting Container Device Interface (CDI) for Nvidia generator...
nvidia-cdi-generator[34610]: jq: parse error: Invalid numeric literal at line 1, column 10
systemd[1]: Finished Container Device Interface (CDI) for Nvidia generator.
```
which might hint at the cause. I have no idea what jq is trying to parse here, though...
