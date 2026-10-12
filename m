From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adno: init at 1.0.6
Date: Mon, 12 Oct 2026 14:22:08 +0000
Message-ID: <570871.rc4249077189@nixpkgs.nixlore.dev>
In-Reply-To: <570871.patch.162bf0d7e66c@nixpkgs.nixlore.dev>
References: <570871@nixpkgs.nixlore.dev> <570871.patch.162bf0d7e66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570871#discussion_r4249077189
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adno/package.nix b/pkgs/by-name/ad/adno/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    exec ${lib.getExe python3} -m http.server "$port" \
> +      --bind "$host" \
> +      --directory "${placeholder "out"}/share/adno" \
> +      "$@"
> +    EOF
> +
> +    chmod +x "$out/bin/adno"
> +  '';

I think it will be better to use `writeShellScriptBin` to create this script and then install it in the package.
