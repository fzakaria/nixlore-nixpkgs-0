From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucida-downloader: 0.9.0 -> 0.10.0
Date: Sun, 06 Dec 2026 14:44:46 +0000
Message-ID: <593348.rc4817262492@nixpkgs.nixlore.dev>
In-Reply-To: <593348.patch.cd58589a867e@nixpkgs.nixlore.dev>
References: <593348@nixpkgs.nixlore.dev> <593348.patch.cd58589a867e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593348#discussion_r4817262492
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lucida-downloader/package.nix b/pkgs/by-name/lu/lucida-downloader/package.nix
> @@ -9,23 +10,37 @@
> [...]
> +      path = "target/*/release/build/${finalAttrs.pname}-*/out";
> +    in
> +    ''
> +      installShellCompletion \
> +        --bash ${path}/${finalAttrs.meta.mainProgram}.bash \
> +        --fish ${path}/${finalAttrs.meta.mainProgram}.fish \
> +        --zsh ${path}/_${finalAttrs.meta.mainProgram}
> +    '';

please avoid using pname and mainProgram here: overriding them would break the build
