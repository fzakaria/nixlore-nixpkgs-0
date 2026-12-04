From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Fri, 04 Dec 2026 12:18:31 +0000
Message-ID: <597185.rc4799682885@nixpkgs.nixlore.dev>
In-Reply-To: <597185.rc4799424009@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev> <597185.rc4799424009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4799682885
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rex-server/tests.nix b/pkgs/by-name/re/rex-server/tests.nix
> @@ -0,0 +1,71 @@
> [...]
> +}:
> +let
> +  inherit (stdenvNoCC) buildPlatform hostPlatform;
> +  bin = lib.getExe rex-server;
> +in
> +lib.optionalAttrs (buildPlatform.canExecute hostPlatform) {
> +  runs = runCommand "rex-runs-check" { } ''
> +    ${bin} --help >/dev/null

Done!
