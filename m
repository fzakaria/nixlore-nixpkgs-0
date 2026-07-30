From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Thu, 30 Jul 2026 10:08:26 +0000
Message-ID: <539500.rc3681826049@nixpkgs.nixlore.dev>
In-Reply-To: <539500.patch.2c2686cbbed0@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.patch.2c2686cbbed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r3681826049
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -581,6 +581,94 @@ rec {
> [...]
> +      || throw "lib.meta.getDarwinApp': The second argument is of type ${typeOf y}, but it should be a string instead.";
> +    assert
> +      match ".*/.*" y == null
> +      || throw "lib.meta.getDarwinApp': The second argument \"${y}\" is a nested path with a \"/\" character, but it should just be the name of the executable instead.";
> +    assert
> +      lib.hasSuffix ".app" y
> +      || throw "lib.meta.getDarwinApp': The second argument \"${y}\" must end in `.app`";
> +    "${lib.getOutput "out" x}/Applications/${y}";

Would we really expect it in out and not bin?
