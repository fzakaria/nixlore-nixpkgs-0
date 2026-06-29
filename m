From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tdlib-purple: init at 2.1.1
Date: Mon, 29 Jun 2026 18:54:37 +0000
Message-ID: <536731.rc3494033049@nixpkgs.nixlore.dev>
In-Reply-To: <536731.patch.1e81f43b1fec@nixpkgs.nixlore.dev>
References: <536731@nixpkgs.nixlore.dev> <536731.patch.1e81f43b1fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536731#discussion_r3494033049
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  env.NIX_CFLAGS_COMPILE = toString (
> +    lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [ "-U__ARM_NEON__" ]
> +  );
> +
> +  meta = {
> +    homepage = "https://github.com/adrighem/tdlib-purple";
> +    description = "libpurple Telegram plugin using tdlib";

```suggestion
    description = "libpurple Telegram plugin using tdlib";
    changelog = "https://github.com/adrighem/tdlib-purple/blob/v${finalAttrs.version}/CHANGELOG.md";
```
not 100% sure the link is right but it looks good i think?
