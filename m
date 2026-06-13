From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sat, 13 Jun 2026 21:48:49 +0000
Message-ID: <523179.rc3408656076@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4432123946@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4432123946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408656076
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -158,15 +158,17 @@ in
>          # breaks pyopenssl's cffi calls, used in remote access feature
>          # not compatible with llvmlite which is required by numba -> librosa
>          MemoryDenyWriteExecute = false;
> -        ProcSubset = "pid";
> +        # required for torch to properly detect the supported engines
> +        # also allow warn_if_missing_x86_64_v2 function to display a deprecation warning on to old CPUs

> allows Music-Assistant to warn, if x86_64-v2 cpu features are missing
