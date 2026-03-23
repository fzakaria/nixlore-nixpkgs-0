From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Mon, 23 Mar 2026 06:50:40 +0000
Message-ID: <499538.rc2973194379@nixpkgs.nixlore.dev>
In-Reply-To: <499538.rc2970053644@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev> <499538.rc2970053644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#discussion_r2973194379
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xperifirm/package.nix b/pkgs/by-name/xp/xperifirm/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +        supportedArches = [
> +          "x86_64"
> +          "x86_32"
> +          "aarch64"
> +        ];
> +        isSupportedArch = platform: lib.any (arch: lib.hasPrefix arch platform) supportedArches;
> +      in
> +      lib.filter isSupportedArch mono.meta.platforms;

I had that, but if Mono platforms support extends, this would automatically pick it up (for instance, if FreeBSD x86_64 was added). I will add a comment since that seems unclear.
