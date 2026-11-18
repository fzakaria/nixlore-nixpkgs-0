From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiddl: init at 3.4.4
Date: Wed, 18 Nov 2026 10:06:13 +0000
Message-ID: <574197.rc4612131959@nixpkgs.nixlore.dev>
In-Reply-To: <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
References: <574197@nixpkgs.nixlore.dev> <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574197#discussion_r4612131959
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiddl/package.nix b/pkgs/by-name/ti/tiddl/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/oskvr37/tiddl";
> +    description = "Download tracks and videos from Tidal with max quality.";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.yuri-becker ];
> +    platforms = lib.platforms.all;

```suggestion
```

Many language-specific builders, including `buildPython*`, set `meta.platforms` to the platforms supported by the builders, so`lib.platforms.all` might declare support for more platforms than what is actually supported by Python in this case. If there's no reason to narrow down `meta.platforms` to a specific list of platforms (e.g. if a package doesn't build on a specific platform), it's best to just omit it for `buildPython*`.
