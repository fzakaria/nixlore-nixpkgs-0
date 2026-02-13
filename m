From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weathr: init at 1.4.0
Date: Fri, 13 Feb 2026 21:58:48 +0000
Message-ID: <489687.rc2806279368@nixpkgs.nixlore.dev>
In-Reply-To: <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
References: <489687@nixpkgs.nixlore.dev> <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489687#discussion_r2806279368
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weathr/package.nix b/pkgs/by-name/we/weathr/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +    rev = "v1.2.3";
> +    sha256 = "sha256-HZhrR3TzVLtkEGkvlKXmMVsZDu5iJ3GQOQyHL1pE7lc=";
> +  };
> +
> +  cargoHash = "sha256-Yn333vSD1GmLpqvtzrSJliZmtEyaDw5HmCdqnxGw3MI=";
> +
> +  doCheck = false;
> +}

You need to set the `meta` attribute, containing various information about the package. See [#meta-attributes](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes)

```suggestion
  meta = {
    description = "Terminal weather app with ascii animation";
    homepage = "https://github.com/veirt/weathr";
    license = with lib.licenses; [ gpl3Plus ];
    maintainers = [ /* consider adding youself */ ];
    mainProgram = "weathr";
  };
}
```
