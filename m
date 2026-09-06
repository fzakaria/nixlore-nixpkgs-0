From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Sun, 06 Sep 2026 13:09:21 +0000
Message-ID: <539500.rc3944031062@nixpkgs.nixlore.dev>
In-Reply-To: <539500.rc3681826049@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.rc3681826049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r3944031062
X-GitHub-Login: toonn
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

I agree, sometimes `bin` has link to a binary inside an application bundle but the bundle as a whole has no place in `bin`.
