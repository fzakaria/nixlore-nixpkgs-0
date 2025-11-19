From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cowsay: cowthink fix #462638
Date: Wed, 19 Nov 2025 12:20:00 +0000
Message-ID: <462949.rc2541775527@nixpkgs.nixlore.dev>
In-Reply-To: <462949.rc2541100031@nixpkgs.nixlore.dev>
References: <462949@nixpkgs.nixlore.dev> <462949.rc2541100031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462949#discussion_r2541775527
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cowsay/package.nix b/pkgs/by-name/co/cowsay/package.nix
> @@ -33,6 +33,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    rm $out/bin/cowthink
> +    cat > $out/bin/cowthink << EOF
> +    #!/usr/bin/env perl
> +    \$0 = "cowthink";
> +    \$ENV{COWPATH} = "\$ENV{COWPATH}" . (\$ENV{COWPATH} ? ":" : "") . "$out/share/cowsay/cows";
> +    do "$out/bin/.cowsay-wrapped";
> +    EOF
> +    chmod +x $out/bin/cowthink

What if you change `--inherit-argv0` to `--argv0 cowthink`?
