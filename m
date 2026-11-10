From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 21:58:01 +0000
Message-ID: <581925.rc4531048788@nixpkgs.nixlore.dev>
In-Reply-To: <581925.rc4528302914@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.rc4528302914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4531048788
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    owner = "wispborne";
> +    repo = "TriOS";
> +    # No `v` prefix on upstream tags.
> +    tag = version;
> +    hash = "sha256-x1yY03Cc4b4nj252BAgqnZhsii637SiAeYS82rzYt+0=";
> +  };
> +in
> +flutter347.buildFlutterApplication {

It does support the function form (`argsFn: lib.fix argsFn`), so the `let` was just a leftover from sharing `src` outside the attribute set. Converted. `preBuild` now derives the CMake search paths from `finalAttrs.buildInputs` instead of a separate `nativeDeps` binding.
