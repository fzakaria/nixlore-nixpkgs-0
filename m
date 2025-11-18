From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-delete-all-messages: init at 0.0.2
Date: Tue, 18 Nov 2025 06:58:22 +0000
Message-ID: <459764.rc2536559682@nixpkgs.nixlore.dev>
In-Reply-To: <459764.rc2535904530@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev> <459764.rc2535904530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764#discussion_r2536559682
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-delete-all-messages/package.nix b/pkgs/by-name/te/telegram-delete-all-messages/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +        mkdir -p $out/lib/${pname}
> +        cp -r * $out/lib/${pname}/
> +        mkdir -p $out/bin
> +        cat > $out/bin/${pname} <<EOF
> +    #!${python3Packages.python.interpreter}
> +    import runpy, sys
> +    runpy.run_path("$out/lib/${pname}/cleaner.py", run_name="__main__")
> +    EOF

Could you please patch the upstream so it uses `#!/usr/bin/env python` shebang so we don't need to wrap it here?
