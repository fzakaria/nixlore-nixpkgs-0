From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Mon, 17 Nov 2025 02:35:44 +0000
Message-ID: <462071.rc2532479663@nixpkgs.nixlore.dev>
In-Reply-To: <462071.rc2531920155@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev> <462071.rc2531920155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#discussion_r2532479663
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "Prayag2";
> +    repo = "drawy";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-5hv6iBTXTXwsmtjzRA+dAIzx/5jtWcOEfORMK0l1DSk=";
> +  };
> +
> +  strictDeps = true;
> +

We can just install the desktop file provided in the repo instead:

```    
install -D --mode=644 \
  $src/deploy/appimage/AppDir/usr/share/applications/drawy.desktop
  --target-directory=$out/share/applications
```
