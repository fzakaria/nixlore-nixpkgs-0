From: "ItsAzM8" <ItsAzM8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Sat, 28 Feb 2026 11:18:44 +0000
Message-ID: <487858.rc2867382114@nixpkgs.nixlore.dev>
In-Reply-To: <487858.rc2836371961@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev> <487858.rc2836371961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858#discussion_r2867382114
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -18,9 +18,12 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> +  doCheck = true;

Looks like you do need it. Threw an exit 1 into the check phase and commented this line out. The build passed. Uncommented it and then it failed.
