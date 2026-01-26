From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: init at 1.0.23
Date: Mon, 26 Jan 2026 02:40:44 +0000
Message-ID: <483252.rc2726199267@nixpkgs.nixlore.dev>
In-Reply-To: <483252.rc2726111734@nixpkgs.nixlore.dev>
References: <483252@nixpkgs.nixlore.dev> <483252.rc2726111734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483252#discussion_r2726199267
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/downkyicore/package.nix b/pkgs/by-name/do/downkyicore/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    app="$out/Applications/DownKyi.app"
> +    mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
> +
> +    install -Dm644 ${./Info.plist} "$app/Contents/Info.plist"
> +    substituteInPlace "$app/Contents/Info.plist" \
> +      --replace-fail "@version@" "${finalAttrs.version}"
> +
> +    install -Dm755 ${builtins.toFile "DownKyi" ''

changed to heredoc and runtimeShell
