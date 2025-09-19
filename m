From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Fri, 19 Sep 2025 12:48:55 +0000
Message-ID: <444295.rc2362780634@nixpkgs.nixlore.dev>
In-Reply-To: <444295.rc2362606396@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev> <444295.rc2362606396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#discussion_r2362780634
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    import sys
> +    sys.path.insert(0, "$out/src")
> +    from main import main
> +    if __name__ == "__main__":
> +         main()
> +    EOF
> +    chmod +x $out/bin/typr
> +  '';

It's true, I'm more familiar with building flakes than packages.

I first tested it with a flake, where this part is needed because otherwise I'm not able to launch `typr`. I then transferred this part also to `package.nix`. But if it's not needed, I'll remove it.
