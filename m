From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcsnc: init at 0.1.0
Date: Thu, 11 Sep 2025 01:45:02 +0000
Message-ID: <441933.rc2338302893@nixpkgs.nixlore.dev>
In-Reply-To: <441933.patch.8e8fd0cdd5d3@nixpkgs.nixlore.dev>
References: <441933@nixpkgs.nixlore.dev> <441933.patch.8e8fd0cdd5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441933#discussion_r2338302893
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcsnc/package.nix b/pkgs/by-name/lr/lrcsnc/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ldflags = [ "-X lrcsnc/internal/setup.version=${finalAttrs.version}" ];
> +
> +  # The tests try to write to a cache or directory that is read-only
> +  doCheck = false;
> +
> +  installPhase = ''
> +    install -Dm755 $GOPATH/bin/lrcsnc $out/bin/${finalAttrs.pname}
> +    install -Dm644 LICENSE $out/share/licenses/${finalAttrs.pname}/LICENSE

don't use pname like this. 

Also, I bet buildGoModule installs the binary correctly by default. If you need the license moved into /share then you can just put that in postInstall.
