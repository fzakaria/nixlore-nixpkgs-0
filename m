From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Tue, 31 Mar 2026 23:49:09 +0000
Message-ID: <503451.rc3019018142@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3019018142
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +        bwrap \
> +          --bind / / \
> +          --bind $TMPDIR/VampTransforms ${bitwig-studio6-unwrapped}/libexec/resources/VampTransforms \
> +          --dev-bind /dev /dev \
> +          ${lib.getExe bitwig-studio6-unwrapped} \
> +          || true
> +
> +        rm -rf $TMPDIR

Probably should double quote this to ensure shell expansion.
