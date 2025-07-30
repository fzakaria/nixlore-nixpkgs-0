From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Wed, 30 Jul 2025 00:58:44 +0000
Message-ID: <429463.rc2241312183@nixpkgs.nixlore.dev>
In-Reply-To: <429463.patch.7db71df6a353@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev> <429463.patch.7db71df6a353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#discussion_r2241312183
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  mvnHash = "sha256-6Qq/7vgA9bWQK+k66qORNwvLKMR1U5yb95DJMWaDq/k=";
> +  mvnParameters = "-Plinux";
> +
> +  # tests want to create an X11 window which isn't often feasable
> +  doCheck = false;
> +
> +  postPatch = ''
> +    substituteInPlace src/deb/filius.desktop --replace 'Exec=/usr/share/filius/filius.sh' 'Exec=filius'

```suggestion
    substituteInPlace src/deb/filius.desktop \
      --replace 'Exec=/usr/share/filius/filius.sh' 'Exec=filius'
```
