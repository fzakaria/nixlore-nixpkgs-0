From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Fri, 20 Nov 2026 01:18:34 +0000
Message-ID: <585745.rc4637320434@nixpkgs.nixlore.dev>
In-Reply-To: <585745.patch.0fb742ee1647@nixpkgs.nixlore.dev>
References: <585745@nixpkgs.nixlore.dev> <585745.patch.0fb742ee1647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745#discussion_r4637320434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fido2-manage/token2-piv-tool.nix b/pkgs/by-name/fi/fido2-manage/token2-piv-tool.nix
> @@ -0,0 +1,58 @@
> [...]
> +    zlib
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isLinux pcsclite;
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace-fail "-Werror" ""
> +
> +    # The fork changed this hex input but retained the original expected bytes.

Would be cool to upstream this
