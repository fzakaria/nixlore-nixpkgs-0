From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Sat, 28 Mar 2026 22:26:05 +0000
Message-ID: <503451.rc3005404325@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3005404325
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      '';
> +    in
> +    ''
> +      runHook preInstall
> +
> +      install -D ${wrapper} $out/bin/bitwig-studio
> +      cp -r ${bitwig-studio6-unwrapped}/share $out
> +

```suggestion
      wrapProgram $out/bin/bitwig-studio \
        --prefix PATH : "${lib.makeBinPath [ bubblewrap ]}"

```
