From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 14 Apr 2026 12:18:54 +0000
Message-ID: <506150.rc3079354752@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3079047420@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3079047420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3079354752
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    let
> +      source =
> +        let
> +          inherit (stdenvNoCC.hostPlatform) system;
> +        in
> +        finalAttrs.passthru.supportedPlatforms.${system}
> +          or (throw "Platform ${system} is not supported by mpm");
> +    in

Wouldn't it make the "lifetime" of the binding wider than necessary? I understand it looks unusual, but it's a similar safeguard preventing misuse of "local" variables as proper scoping in other languages
