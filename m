From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Fri, 03 Jul 2026 15:39:21 +0000
Message-ID: <537184.rc3520827490@nixpkgs.nixlore.dev>
In-Reply-To: <537184.patch.f245dd649174@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.patch.f245dd649174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3520827490
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  xeus-cpp = callPackage ./xeus-cpp.nix { };
> +
> +  mkKernelSpec = std: {
> +    displayName = builtins.replaceStrings [ "c++" ] [ "C++ " ] std;
> +    argv = [
> +      "${xeus-cpp}/bin/xcpp"
> +      "-std=${std}"
> +      "-f"

The cpp kernel specs in the xeus-cpp repo also contain the include and resource directory flags (see https://github.com/compiler-research/xeus-cpp/blob/82f9064929138f60995bfa12d0b82a382ff6a1b0/share/jupyter/kernels/xcpp17/kernel.json.in#L7). Any reason why they have been left off here?
