From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili-tui: init at 1.0.6
Date: Fri, 09 Jan 2026 13:51:13 +0000
Message-ID: <478306.rc2676268655@nixpkgs.nixlore.dev>
In-Reply-To: <478306.patch.3cbdd1157865@nixpkgs.nixlore.dev>
References: <478306@nixpkgs.nixlore.dev> <478306.patch.3cbdd1157865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478306#discussion_r2676268655
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili-tui/package.nix b/pkgs/by-name/bi/bilibili-tui/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  env.OPENSSL_NO_VENDOR = true;
> +
> +  # Wrap mpv as fallback; users should prefer their system's mpv in PATH
> +  postInstall = lib.optionalString withMpv ''
> +    wrapProgram $out/bin/bilibili-tui \
> +      --suffix PATH : ${
> +        lib.makeBinPath [
> +          mpv-unwrapped

Why using the unwrapped package here?
