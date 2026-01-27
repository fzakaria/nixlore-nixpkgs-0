From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: fix build on non-Linux
Date: Tue, 27 Jan 2026 23:25:57 +0000
Message-ID: <484432.rc2734237427@nixpkgs.nixlore.dev>
In-Reply-To: <484432.patch.fe82968a08de@nixpkgs.nixlore.dev>
References: <484432@nixpkgs.nixlore.dev> <484432.patch.fe82968a08de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484432#discussion_r2734237427
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
> @@ -47,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "--enable-watch8bit"
>    ]
>    ++ lib.optionals withSystemd [ "--with-systemd" ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-pidwait" ]

Should this be:

```suggestion
  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [ "--disable-pidwait" ]
```
?
