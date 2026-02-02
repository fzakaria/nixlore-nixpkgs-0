From: "camuward" <camuward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nvidia: add suspend-then-hibernate systemd service
Date: Mon, 02 Feb 2026 09:37:37 +0000
Message-ID: <440422.rc2753417140@nixpkgs.nixlore.dev>
In-Reply-To: <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev> <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422#discussion_r2753417140
X-GitHub-Login: camuward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -594,15 +594,32 @@ in
> [...]
> +                nvidia-suspend-then-hibernate = {
> +                  description = "NVIDIA system suspend-then-hibernate actions";
> +                  path = [ pkgs.kbd ];
> +                  serviceConfig = {
> +                    Type = "oneshot";
> +                    ExecStart = [
> +                      "${nvidia_x11.out}/bin/nvidia-sleep.sh 'is-suspend-then-hibernate-supported'"
> +                      "${nvidia_x11.out}/bin/nvidia-sleep.sh 'suspend-then-hibernate'"

```suggestion
                      "${nvidia_x11.out}/bin/nvidia-sleep.sh 'suspend'"
```
to match the service definition provided in <https://github.com/NixOS/nixpkgs/pull/440422#discussion_r2507762475>, since `nvidia-sleep.sh` has no `suspend-then-hibernate` case
