From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll-kio: init at ${recoll.version}
Date: Mon, 13 Jul 2026 14:20:56 +0000
Message-ID: <541463.rc3571406603@nixpkgs.nixlore.dev>
In-Reply-To: <541463.patch.aae8cda0c302@nixpkgs.nixlore.dev>
References: <541463@nixpkgs.nixlore.dev> <541463.patch.aae8cda0c302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541463#discussion_r3571406603
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recoll-kio/package.nix b/pkgs/by-name/re/recoll-kio/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  buildInputs = [
> +    kdePackages.kio
> +    recoll
> +    xapian
> +  ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
Overriding the entire patchPhase breaks the normal `patches` attribute.
