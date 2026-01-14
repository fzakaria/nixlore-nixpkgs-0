From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Wed, 14 Jan 2026 20:13:41 +0000
Message-ID: <476532.rc2691892837@nixpkgs.nixlore.dev>
In-Reply-To: <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev> <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532#discussion_r2691892837
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # Relax the upper bound to accept the 0.9 series, consistent with uv’s documentation examples:
> +  # https://docs.astral.sh/uv/concepts/build-backend/#using-the-uv-build-backend
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3,<0.10.0'
> +  '';
> +
> +  # Upstream tests require Docker-based Supabase Auth integration containers, which are unavailable in the Nix build sandbox.

From what I can see, this is incorrect. They seem to run just fine without gotrue, so I suggest we run them via `pytestCheckHook`.
