From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-delete-all-messages: init at 0.0.2
Date: Tue, 18 Nov 2025 09:52:20 +0000
Message-ID: <459764.rc2537209493@nixpkgs.nixlore.dev>
In-Reply-To: <459764.rc2535904530@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev> <459764.rc2535904530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764#discussion_r2537209493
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

No, I meant adding the shebang to the main python script in your fork so we can just pull that in, and with `patchShebangs`, it should just work without wrapping.
