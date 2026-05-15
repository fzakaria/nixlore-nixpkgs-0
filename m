From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntlm_theft: init at 0-unstable-2026-09-09
Date: Fri, 15 May 2026 22:18:57 +0000
Message-ID: <506133.rc3251287467@nixpkgs.nixlore.dev>
In-Reply-To: <506133.r4301679751@nixpkgs.nixlore.dev>
References: <506133@nixpkgs.nixlore.dev> <506133.r4301679751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506133#discussion_r3251287467
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntlm-theft/package.nix b/pkgs/by-name/nt/ntlm-theft/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 ntlm_theft.py $out/bin/ntlm_theft
> +
> +    mkdir -p $out/share/ntlm_theft/
> +
> +    cp -r templates $out/share/ntlm_theft/
> +    ln -s $out/share/ntlm_theft/templates $out/bin/templates

I think you should rather patch the script to use `$out/share/ntlm_theft/`
