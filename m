From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maki: init at 0.6.5
Date: Thu, 29 Oct 2026 11:24:49 +0000
Message-ID: <562625.rc4411717484@nixpkgs.nixlore.dev>
In-Reply-To: <562625.patch.f0b9fb42ac4f@nixpkgs.nixlore.dev>
References: <562625@nixpkgs.nixlore.dev> <562625.patch.f0b9fb42ac4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562625#discussion_r4411717484
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maki/package.nix b/pkgs/by-name/ma/maki/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +  };
> +
> +  # Uses https://github.com/rtk-ai/rtk if it is installed in $PATH
> +  postInstall = ''
> +    wrapProgram $out/bin/maki \
> +      --prefix PATH : "${lib.makeBinPath [ rtk ]}"

I would rather not force rtk. Apparently it's enough to add it in PATH for maki to pick it up so no need to wrap.
