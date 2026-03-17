From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiwix-apple: init at 3.13.0
Date: Tue, 17 Mar 2026 23:20:22 +0000
Message-ID: <500784.rc2950028650@nixpkgs.nixlore.dev>
In-Reply-To: <500784.rc2949911354@nixpkgs.nixlore.dev>
References: <500784@nixpkgs.nixlore.dev> <500784.rc2949911354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500784#discussion_r2950028650
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwix-apple/package.nix b/pkgs/by-name/ki/kiwix-apple/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    undmg
> +    makeWrapper
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/{Applications,bin}
> +    mv Kiwix.app $out/Applications/
> +    makeWrapper $out/Applications/Kiwix.app/Contents/MacOS/Kiwix $out/bin/kiwix

Is there any particular preference for using short flags (`-p`, `-r`) vs. the full name (`--parents`, `--recursive`)? `mkdir -p`, for example, seems much more commonly used in the repo than `mkdir --parents`
