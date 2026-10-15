From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinchflat-ngx: init at 2026.10.15
Date: Thu, 15 Oct 2026 18:13:21 +0000
Message-ID: <573009.rc4286634602@nixpkgs.nixlore.dev>
In-Reply-To: <573009.rc4285881798@nixpkgs.nixlore.dev>
References: <573009@nixpkgs.nixlore.dev> <573009.rc4285881798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573009#discussion_r4286634602
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    yarn
> +  ];
> +  buildInputs = [ nodejs ];
> +
> +  postPatch = ''
> +    sed -i '/config :esbuild/a  path: "${lib.getExe esbuild}",' config/config.exs
> +    sed -i '/config :tailwind/a  path: "${lib.getExe tailwindcss_4}",' config/config.exs
> +  '';

yeah, not sure why i went with sed here instead of substituteInPlace. 🤦 

One day I should get around to just submitting env var overrides upstream to these two modules.
