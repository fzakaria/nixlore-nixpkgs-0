From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toktop: init at 0.1.4
Date: Mon, 22 Dec 2025 23:07:16 +0000
Message-ID: <473438.rc2641483653@nixpkgs.nixlore.dev>
In-Reply-To: <473438.r3606029337@nixpkgs.nixlore.dev>
References: <473438@nixpkgs.nixlore.dev> <473438.r3606029337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473438#discussion_r2641483653
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toktop/default.nix b/pkgs/by-name/to/toktop/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +    repo = "toktop";
> +    rev = "acb4ce23ec0ba86bafda049ace6267bfb410e5c1";
> +  };
> +  nativeBuildInputs = with pkgs; [pkg-config];
> +  buildInputs = with pkgs; [openssl];
> +
> +  OPENSSL_NO_VENDOR = 1;
> +  PKG_CONFIG_PATH = "${pkgs.openssl.dev}/lib/pkgconfig";

```suggestion
  env = {
    OPENSSL_NO_VENDOR = 1;
    PKG_CONFIG_PATH = "${lib.getDev openssl}/lib/pkgconfig";
  };
```
