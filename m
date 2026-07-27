From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimega: init at 3.0.1
Date: Mon, 27 Jul 2026 08:25:34 +0000
Message-ID: <544060.rc3655510142@nixpkgs.nixlore.dev>
In-Reply-To: <544060.rc3654343087@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev> <544060.rc3654343087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060#discussion_r3655510142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimega/package.nix b/pkgs/by-name/mi/minimega/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  postFixup = ''
> +    # Wrap miniweb to pass the webroot
> +    wrapProgram $out/bin/miniweb \
> +      --add-flags "-root $out/share/web"
> +
> +    # Wrap minidoc to pass the base and root paths
> +    wrapProgram $out/bin/minidoc \
> +      --add-flags "-base $out/share/doc/template" \

It should be $out/share/minimega/doc/.....
