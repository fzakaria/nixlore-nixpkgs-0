From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.google-play-scraper: init at 1.2.7, python3Packages.shelljob: init at 0.6.3, python3Packages.apksigtool: init at 0.1.0, python3Packages.httptools: init at 5.0.0, python3Packages.libsast: init at 3.1.8, mobsf: init at 4.5.2
Date: Mon, 07 Sep 2026 17:51:57 +0000
Message-ID: <435936.rc3951817591@nixpkgs.nixlore.dev>
In-Reply-To: <435936.patch.3e37c799a74f@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev> <435936.patch.3e37c799a74f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936#discussion_r3951817591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shelljob/default.nix b/pkgs/development/python-modules/shelljob/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-UJ8DcQaYUiZMZ4hh2juQ/HUwY4LtH6GDjZWioNnfBmw=";
> +  };
> +
> +  # setup.py version value in tag is invalid, see https://github.com/mortoray/shelljob/blob/v0.6.3/setup.py#L20
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail '0.6.2' '0.6.3'

Please use final.Attrs.version here
