From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zzt-rust: init at 1.0.1
Date: Thu, 10 Dec 2026 00:34:48 +0000
Message-ID: <600096.rc4865806150@nixpkgs.nixlore.dev>
In-Reply-To: <600096.patch.7e98fa98ab9e@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev> <600096.patch.7e98fa98ab9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096#discussion_r4865806150
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210003448.Cr_fRxw36pdvvMBZwdYfpxgztQgjiZrORDyo4E0hYVY@z>

> diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm644 assets/ZZT.DAT "$out/share/zzt-rust/ZZT.DAT"
> +    install -Dm644 reference/reconstruction-of-zzt/RES/DEMO.ZZT "$out/share/zzt-rust/DEMO.ZZT"
> +    install -Dm644 reference/reconstruction-of-zzt/DOC/*.HLP -t "$out/share/zzt-rust/"
> +
> +    mkdir -p "$out/share/applications"
> +    substitute packaging/linux/io.github.duhubz.zzt-rust.desktop \

```suggestion
    substituteInPlace packaging/linux/io.github.duhubz.zzt-rust.desktop \
```
