From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Fri, 20 Mar 2026 00:29:34 +0000
Message-ID: <500513.rc2963418510@nixpkgs.nixlore.dev>
In-Reply-To: <500513.rc2943299711@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev> <500513.rc2943299711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#discussion_r2963418510
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
> @@ -25,55 +25,60 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      source utils/generate-man.sh
>    '';
>  
>    postInstall = ''
> -    install -Dm444 -t $out/lib/systemd/system docs/examples/conf/{ntpd-rs,ntpd-rs-metrics}.service
>      installManPage docs/precompiled/man/{ntp.toml.5,ntp-ctl.8,ntp-daemon.8,ntp-metrics-exporter.8}
> +    install -Dm444 docs/examples/conf/{ntpd-rs,ntpd-rs-metrics}.service \
> +      --target-directory="$out"/lib/systemd/system

Personally, I prefer the GNU style multi-letter options in source files since it gives more clarity to less experience POSIX system users.
