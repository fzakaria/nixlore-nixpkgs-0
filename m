From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Tue, 24 Feb 2026 18:17:06 +0000
Message-ID: <474910.rc2848818827@nixpkgs.nixlore.dev>
In-Reply-To: <474910.rc2651110995@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.rc2651110995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2848818827
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-tools-gui/package.nix b/pkgs/by-name/al/alice-tools-gui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --replace-fail "qt5" "qt6"
> +  '';
> +
> +  # Default install step only installs a static library of a build dependency
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 src/alice $out/bin/alice

Reverted to dontWrapQtApps = true + manual wrapping only for galice
