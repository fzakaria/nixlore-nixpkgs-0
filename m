From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cowsay: cowthink fix #462638
Date: Tue, 18 Nov 2025 20:18:00 +0000
Message-ID: <462949.rc2539603218@nixpkgs.nixlore.dev>
In-Reply-To: <462949.patch.cac36c26545f@nixpkgs.nixlore.dev>
References: <462949@nixpkgs.nixlore.dev> <462949.patch.cac36c26545f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462949#discussion_r2539603218
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cowsay/package.nix b/pkgs/by-name/co/cowsay/package.nix
> @@ -31,8 +31,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        rm $out/bin/cowthink
> +        cat > $out/bin/cowthink << EOF
> +    #!/usr/bin/env perl
> +    \$0 = "cowthink";
> +    \$ENV{COWPATH} = "\$ENV{COWPATH}" . (\$ENV{COWPATH} ? ":" : "") . "$out/share/cowsay/cows";
> +    do "$out/bin/.cowsay-wrapped";
> +    EOF
> +        chmod +x $out/bin/cowthink

```suggestion
    wrapProgram $out/bin/cowsay \
      --suffix COWPATH : $out/share/cowsay/cows

    # Replace the cowthink symlink with a Perl wrapper that sets $0 correctly
    # This is necessary because exec -a doesn't work for Perl scripts
    rm $out/bin/cowthink
    cat > $out/bin/cowthink << EOF
    #!/usr/bin/env perl
    \$0 = "cowthink";
    \$ENV{COWPATH} = "\$ENV{COWPATH}" . (\$ENV{COWPATH} ? ":" : "") . "$out/share/cowsay/cows";
    do "$out/bin/.cowsay-wrapped";
    EOF
    chmod +x $out/bin/cowthink
```
no need to play with indentation, just keep things level
