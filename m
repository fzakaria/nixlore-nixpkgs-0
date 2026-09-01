From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotonoha: init at 0.2.1
Date: Tue, 01 Sep 2026 09:54:05 +0000
Message-ID: <558686.rc3902925812@nixpkgs.nixlore.dev>
In-Reply-To: <558686.rc3902832190@nixpkgs.nixlore.dev>
References: <558686@nixpkgs.nixlore.dev> <558686.rc3902832190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558686#discussion_r3902925812
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotonoha/package.nix b/pkgs/by-name/ko/kotonoha/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    install -Dm644 packaging/kotonoha.1 \
> +      "$out/share/man/man1/kotonoha.1"
> +  '';
> +
> +  # Python's wrapper is a shell script, so wrapQtAppsHook does not detect it.
> +  dontWrapQtApps = true;
> +  postFixup = ''
> +    wrapQtApp "$out/bin/kotonoha"

Thanks for pointing this out! I changed the package to pass qtWrapperArgs to the Python-generated launcher in preFixup and removed the extra wrapQtApp call, so the launcher is wrapped only once.
