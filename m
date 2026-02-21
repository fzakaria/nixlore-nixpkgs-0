From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{shellingham,git-dummy}: cleanup
Date: Sat, 21 Feb 2026 23:32:05 +0000
Message-ID: <492860.rc2836812894@nixpkgs.nixlore.dev>
In-Reply-To: <492860.patch.3af4a2b8e14f@nixpkgs.nixlore.dev>
References: <492860@nixpkgs.nixlore.dev> <492860.patch.3af4a2b8e14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492860#discussion_r2836812894
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shellingham/default.nix b/pkgs/development/python-modules/shellingham/default.nix
> @@ -2,24 +2,32 @@
> [...]
> -    tag = version;
> +    tag = finalAttrs.version;
>      hash = "sha256-xeBo3Ok+XPrHN4nQd7M8/11leSV/8z1f7Sj33+HFVtQ=";
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  postPatch = ''
> +    substituteInPlace src/shellingham/posix/ps.py \

whats is this for ? is there env there ps not already in path ?
