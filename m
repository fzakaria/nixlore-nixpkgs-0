From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: init at 1.0.0
Date: Thu, 13 Nov 2025 08:43:35 +0000
Message-ID: <459902.rc2522354184@nixpkgs.nixlore.dev>
In-Reply-To: <459902.rc2522173770@nixpkgs.nixlore.dev>
References: <459902@nixpkgs.nixlore.dev> <459902.rc2522173770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459902#discussion_r2522354184
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    "-lXinerama"
> +    "-lXrandr"
> +  ]);
> +
> +  # LTO needs special setup on Linux
> +  postPatch = lib.optionalString clangStdenv.isLinux ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'

All I know is that linking fails without this.
If you grep nixpkgs for ``juce_recommended_lto_flags`` you'll see the same or similar comment lines there.
