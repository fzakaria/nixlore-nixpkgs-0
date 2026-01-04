From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Sun, 04 Jan 2026 09:37:35 +0000
Message-ID: <471712.rc2659537071@nixpkgs.nixlore.dev>
In-Reply-To: <471712.rc2659535738@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.rc2659535738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2659537071
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    site_packages=$out/${python3Packages.python.sitePackages}
> +    cp -r $src/librelane/scripts $site_packages/librelane/
> +    cp -r $src/librelane/examples $site_packages/librelane/
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/librelane \
> +      --set PYTHONPATH "$PYTHONPATH" \

```suggestion
      --suffix PYTHONPATH : "$PYTHONPATH" \
```

Completely overriding PYTHONPATH prevents users from being able to load plugins: https://librelane.readthedocs.io/en/latest/usage/writing_plugins.html
