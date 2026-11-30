From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] _0wm-{client,server}: init
Date: Mon, 30 Nov 2026 14:05:17 +0000
Message-ID: <592528.rc4740257685@nixpkgs.nixlore.dev>
In-Reply-To: <592528.patch.99c3271d15fb@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev> <592528.patch.99c3271d15fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528#discussion_r4740257685
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_0wm-client/package.nix b/pkgs/by-name/_0/_0wm-client/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    ''}
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${lib.getExe serve} $out/bin/0wm-client \
> +      --prefix PATH : ${lib.makeBinPath [ xsel ]} \

Would be nice to know why this is needed. If this is needed then what about for wayland users?
