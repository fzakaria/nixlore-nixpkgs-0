From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Sun, 06 Dec 2026 13:35:10 +0000
Message-ID: <432725.rc4816997093@nixpkgs.nixlore.dev>
In-Reply-To: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4816997093
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  ];
> +
> +  preInstallCheck = ''
> +    mkdir -p "$TMPDIR/gz-conf"
> +    cat > "$TMPDIR/gz-conf/test.yaml" <<EOF
> +    format: 1.0.0
> +    library_name: test
> +    library_version: ${finalAttrs.version}

How come this is different from the yml you have in the passthru test? Also, maybe there's no point in having both of them - `preInstallCheck` is stronger and hence there's no need for the `passthru.tests.smoke` IMO. Not to mention the fact you are duplicating a `yml` code here.

BTW for this to work with an external `test.yml` file in the `gz-tools/` directory, I'd use `@version@` and use `substitute`:

https://github.com/NixOS/nixpkgs/blob/a10605f386a248986a417f5783fd3ca04710a1a7/doc/packages/build-support.md?plain=1#L9-L34
