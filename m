From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.configobj: init
Date: Mon, 15 Jun 2026 21:53:18 +0000
Message-ID: <531952.rc3416792077@nixpkgs.nixlore.dev>
In-Reply-To: <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
References: <531952@nixpkgs.nixlore.dev> <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531952#discussion_r3416792077
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/configobj/default.nix b/pkgs/pkgs-lib/formats/configobj/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      lib.types.atom = anything;
> +
> +      generate =
> +        name: value:
> +        pkgs.runCommand name
> +          {
> +            nativeBuildInputs = [
> +              (pkgs.python3.withPackages (ps: with ps; [ configobj ]))

```suggestion
              (pkgs.python3.withPackages (ps: [ ps.configobj ]))
```

Nit: let's avoid using a `with` we don't need; it has a performance cost on top of all its other pitfalls.
