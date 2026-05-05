From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nireports: init at 25.3.0
Date: Tue, 05 May 2026 14:15:05 +0000
Message-ID: <509584.rc3189125862@nixpkgs.nixlore.dev>
In-Reply-To: <509584.patch.f664e07d0f59@nixpkgs.nixlore.dev>
References: <509584@nixpkgs.nixlore.dev> <509584.patch.f664e07d0f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509584#discussion_r3189125862
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    tex
> +    ghostscript
> +  ];
> +
> +  preCheck = ''
> +    export MPLCONFIGDIR=$(mktemp -d)
> +    export TEMPLATEFLOW_HOME=$(mktemp -d)
> +    export HOME=$(mktemp -d)

Normally you can use `writeableTmpdirAsHomeHook` for this, but in this case maybe it doesn't make sense. (Also, it's very likely unnecessary to set MPLCONFIGDIR here just to silence that warning.)
