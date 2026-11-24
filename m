From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Tue, 24 Nov 2026 12:09:36 +0000
Message-ID: <585745.rc4679765919@nixpkgs.nixlore.dev>
In-Reply-To: <585745.patch.0fb742ee1647@nixpkgs.nixlore.dev>
References: <585745@nixpkgs.nixlore.dev> <585745.patch.0fb742ee1647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745#discussion_r4679765919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -1,138 +1,141 @@
> [...]
> -    })
> -  ];
> +    postInstall = ''
> +      for tool in token cred assert; do
> +        ln -s ${libfido2-token2}/bin/fido2-$tool $out/bin/token2-fido2-$tool
> +      done
> +      ln -s ${token2-piv-tool}/bin/token2-piv-tool $out/bin/token2-piv-tool
> +    ''

Can't we wrap the binary to contain the packages in PATH?
