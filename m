From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sacremoses: 0.0.35 -> 0.1.1
Date: Tue, 17 Feb 2026 18:17:30 +0000
Message-ID: <491271.rc2818426917@nixpkgs.nixlore.dev>
In-Reply-To: <491271.patch.e60e61c60030@nixpkgs.nixlore.dev>
References: <491271@nixpkgs.nixlore.dev> <491271.patch.e60e61c60030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491271#discussion_r2818426917
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
> @@ -6,33 +6,37 @@
> [...]
> +    tqdm
>    ];
>  
> -  nativeCheckInputs = [ pytest ];
> +  nativeCheckInputs = [ pytestCheckHook ];
>    # ignore tests which call to remote host
>    checkPhase = ''
>      pytest -k 'not truecase'

Delete these lines also. `disabledTestMarks` will disable `truecase` for you.
