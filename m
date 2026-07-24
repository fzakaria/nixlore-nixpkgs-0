From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Fri, 24 Jul 2026 15:32:36 +0000
Message-ID: <536963.rc3646466119@nixpkgs.nixlore.dev>
In-Reply-To: <536963.rc3543756876@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev> <536963.rc3543756876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963#discussion_r3646466119
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    colour
> +    matplotlib
> +  ];
> +
> +  preCheck = ''
> +    # silence matplotlib warning
> +    export MPLCONFIGDIR=$(mktemp -d)
> +  '';

```
Matplotlib created a temporary cache directory at /build/matplotlib-hl7mc13c because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
```

I got this message. I saw many pkgs use this fix. Removed now.
