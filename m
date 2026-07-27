From: "zeusec" <zeusec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: find the driver's graphics configs
Date: Mon, 27 Jul 2026 14:00:37 +0000
Message-ID: <539636.rc3657901439@nixpkgs.nixlore.dev>
In-Reply-To: <539636.rc3621489169@nixpkgs.nixlore.dev>
References: <539636@nixpkgs.nixlore.dev> <539636.rc3621489169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539636#discussion_r3657901439
X-GitHub-Login: zeusec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -259,6 +269,23 @@
> [...]
> +            # ignored, as the loader queries the driver directly.
> +            vulkan-icd-manifest = pkgs.writeText "nvidia-icd.json" (
> +              builtins.toJSON {
> +                file_format_version = "1.0.0";
> +                ICD = {
> +                  library_path = "libGLX_nvidia.so.0";
> +                  api_version = "1.3.0";
> +                };

Done. `nvidia_x11` has no `lib` output, so `lib.getLib` gives `out`, the same prefix `builder.sh` writes into `library_path`, and we already mount that unconditionally. I used `${lib.getLib nvidia-driver}/share/…` rather than driverLink so it doesn't depend on `/run/opengl-driver`.

The sonames were being resolved by the `update-ldcache` hook, not `mount-nvidia-docker-1-directories`.

The new test node is needed because the existing ones set `hardware.nvidia.package` to `nvidiaPackages.stable.open`, so the manifests get dropped by the `[ -e "$hostPath" ]` check, along with the nvidia-* executables. Fixing the shared default makes the referential-integrity subtest run for real and it then fails on `libnvidia-fbc.so`, so I left it alone for now.
