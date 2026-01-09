From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili-tui: init at 1.0.6
Date: Fri, 09 Jan 2026 06:34:28 +0000
Message-ID: <478306.rc2675024678@nixpkgs.nixlore.dev>
In-Reply-To: <478306.patch.3cbdd1157865@nixpkgs.nixlore.dev>
References: <478306@nixpkgs.nixlore.dev> <478306.patch.3cbdd1157865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478306#discussion_r2675024678
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili-tui/package.nix b/pkgs/by-name/bi/bilibili-tui/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];

```suggestion
  nativeBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ];
  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
```
