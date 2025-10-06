From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oneDNN_2: reintroduce and unbreak, rocmPackages.migraphx: use oneDNN_2
Date: Mon, 06 Oct 2025 16:02:34 +0000
Message-ID: <448964.rc2407201472@nixpkgs.nixlore.dev>
In-Reply-To: <448964.rc2407093265@nixpkgs.nixlore.dev>
References: <448964@nixpkgs.nixlore.dev> <448964.rc2407093265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448964#discussion_r2407201472
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/migraphx/default.nix b/pkgs/development/rocm-modules/6/migraphx/default.nix
> @@ -53,15 +53,22 @@ let
>        ]
>      )
>    );
> -  oneDNN' = oneDNN.overrideAttrs rec {
> +  # TODO(@LunNova): stop overriding here once oneDNN 3 is supported
> +  # Upstream issue: https://github.com/ROCm/AMDMIGraphX/issues/4351
> +  oneDNN' = oneDNN.overrideAttrs (old: rec {

I remember asking not to drop oneDNN_2 in https://github.com/NixOS/nixpkgs/pull/416821#issuecomment-2982745576 :sob: 

I guess that's cleaner, I'll revert the drop and set the team to rocm rather than the old maintainers.
