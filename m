From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moribito: init at 0.2.6
Date: Mon, 15 Sep 2025 15:21:11 +0000
Message-ID: <443173.rc2349360007@nixpkgs.nixlore.dev>
In-Reply-To: <443173.rc2349317446@nixpkgs.nixlore.dev>
References: <443173@nixpkgs.nixlore.dev> <443173.rc2349317446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443173#discussion_r2349360007
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moribito/package.nix b/pkgs/by-name/mo/moribito/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  meta = {
> +    description = "Terminal LDAP explorer";
> +    homepage = "https://github.com/ericschmar/moribito";
> +    changelog = "https://github.com/ericschmar/moribito/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kumpelinus ];
> +    mainProgram = "moribito";
> +    platforms = lib.platforms.linux;

Just a heads ups that `lib.platforms.all` includes weird targets like ghcjs, redox, wasm and more, where this package definitely doesn't run. It's not a big deal since the entirety of nixpkgs is messily tagged, but I thought I'd mention it anyway for future reference. `with lib.platforms; linux ++ darwin ++ windows` is more accurate.

If you just drop the line altogether, it'll be marked with `platforms = go.meta.platforms`, which is probably a good enough approximation.
