From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili-tui: init at 1.0.6
Date: Fri, 09 Jan 2026 15:30:28 +0000
Message-ID: <478306.rc2676627888@nixpkgs.nixlore.dev>
In-Reply-To: <478306.rc2676268655@nixpkgs.nixlore.dev>
References: <478306@nixpkgs.nixlore.dev> <478306.rc2676268655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478306#discussion_r2676627888
X-GitHub-Login: puiyq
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

The wrapped mpv is mainly for enabling mpv scripts. For bilibili-tui, it’s used only as a fallback,it only needed to place in the PATH for bilibili-tui usage; users who want mpv scripting can provide their own full mpv.
