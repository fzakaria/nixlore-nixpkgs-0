From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsdisplay: init at 0.2.5; lsgpus: init at 0.2.6
Date: Sat, 22 Aug 2026 18:26:32 +0000
Message-ID: <555371.rc3836711793@nixpkgs.nixlore.dev>
In-Reply-To: <555371.patch.0ffac3101cec@nixpkgs.nixlore.dev>
References: <555371@nixpkgs.nixlore.dev> <555371.patch.0ffac3101cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555371#discussion_r3836711793
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsgpus/package.nix b/pkgs/by-name/ls/lsgpus/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # Tests unittest embarques : ils s'auto-invoquent (--help/--version) et
> +  # mockent le reste, donc ils tournent sans GPU ni nvidia-smi/rocm-smi.
> +  checkPhase = ''
> +    runHook preCheck
> +    python -m unittest discover -s tests -v
> +    runHook postCheck
> +  '';

Can `unittestCheckHook` be used instead? See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-unittestcheckhook-using-unittestcheckhook
