From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Mon, 19 Oct 2026 13:06:03 +0000
Message-ID: <564752.rc4314156088@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.977e797f5c75@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.977e797f5c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4314156088
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtelio/package.nix b/pkgs/by-name/li/libtelio/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    new = ('${finalAttrs.version}'.encode() + b'\0' * 129)[:129]
> +    with open(path, 'r+b') as f:
> +      data = f.read()
> +      assert data.count(placeholder) == 1
> +      f.seek(0)
> +      f.write(data.replace(placeholder, new))
> +    "
> +  '';

I find directly modifying a `.so` file a little strange.
