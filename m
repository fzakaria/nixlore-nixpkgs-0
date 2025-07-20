From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint: modernize, update OctoPrint-FirmwareCheck version
Date: Sun, 20 Jul 2025 15:42:42 +0000
Message-ID: <426962.rc2217866287@nixpkgs.nixlore.dev>
In-Reply-To: <426962.patch.6a204cf0e717@nixpkgs.nixlore.dev>
References: <426962@nixpkgs.nixlore.dev> <426962.patch.6a204cf0e717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426962#discussion_r2217866287
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
> @@ -393,15 +428,18 @@ in
> [...]
>      ];
>  
>      preConfigure = ''
>        # PrintTimeGenius ships with marlin-calc binaries for multiple architectures
>        rm */analyzers/marlin-calc*
> -      sed 's@"{}.{}".format(binary_base_name, machine)@"${marlin-calc}/bin/marlin-calc"@' -i */analyzers/analyze_progress.py
> +      substituteInPlace */analyzers/analyze_progress.py \
> +        --replace-fail '"{}.{}".format(binary_base_name, machine)' '"${marlin-calc}/bin/marlin-calc"'

A bit more readable.
Also this will fail if this patch no longer applies.
