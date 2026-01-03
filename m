From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dfu-programmer: 0.7.2 -> 1.1.0
Date: Sat, 03 Jan 2026 07:13:13 +0000
Message-ID: <476376.rc2658772956@nixpkgs.nixlore.dev>
In-Reply-To: <476376.patch.2772a883a964@nixpkgs.nixlore.dev>
References: <476376@nixpkgs.nixlore.dev> <476376.patch.2772a883a964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476376#discussion_r2658772956
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfu-programmer/package.nix b/pkgs/by-name/df/dfu-programmer/package.nix
> @@ -1,29 +1,50 @@
> [...]
> +
> +  # No build configured in source, automake requires ChangeLog to exist
> +  preAutoreconf = ''
> +    touch ChangeLog
> +  '';
> +
> +  postPatch = ''
> +    patchShebangs .

We don't do this automatically for a reason: it breaks cross compilation.

Please separate files for runtime and for build time. In this case, for example,


```suggestion
    patchShebangs --build bootstrap.sh
    patchShebangs --build update-bash-completion.sh
```
