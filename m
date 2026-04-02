From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Thu, 02 Apr 2026 05:47:20 +0000
Message-ID: <497465.rc3026029443@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3026029443
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +
> +      installPhase = ''
> +        runHook preInstall
> +
> +        mkdir -p $out
> +        find . -type d -name node_modules -exec cp -R --parents {} $out \;
> +
> +        runHook postInstall

Nitpick: I see for some places, you are using the GNU style long options, for example, `cp --parents`.  I would keep them consistent, either use short ones or long ones for all of them.  Personally, I prefer the GNU style.
