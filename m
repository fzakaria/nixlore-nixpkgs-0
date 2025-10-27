From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.chipwhisperer: init at 5.7.0
Date: Mon, 27 Oct 2025 21:49:21 +0000
Message-ID: <454070.rc2467167383@nixpkgs.nixlore.dev>
In-Reply-To: <454070.rc2462667209@nixpkgs.nixlore.dev>
References: <454070@nixpkgs.nixlore.dev> <454070.rc2462667209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454070#discussion_r2467167383
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chipwhisperer/default.nix b/pkgs/development/python-modules/chipwhisperer/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "newaetech";
> +    repo = "chipwhisperer";
> +    tag = version;
> +    hash = "sha256-C7QP044QEP7vmz1lMseLtMTYoKn5SoFV/q9URY7yQ6I=";
> +  };
> +
> +  disable = pythonAtLeast "3.9";

> nixpkgs only supports version 3.10 at the earliest. If this is the case, please close the pr

My understanding is that this line disables versions *below* 3.9, not above. I got this from [here](https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines) - should I be using `disabled` and `pythonOlder` instead?
