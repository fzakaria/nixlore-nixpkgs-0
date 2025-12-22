From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toktop: init at 0.1.4
Date: Mon, 22 Dec 2025 23:06:30 +0000
Message-ID: <473438.rc2641482571@nixpkgs.nixlore.dev>
In-Reply-To: <473438.r3606029337@nixpkgs.nixlore.dev>
References: <473438@nixpkgs.nixlore.dev> <473438.r3606029337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473438#discussion_r2641482571
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toktop/default.nix b/pkgs/by-name/to/toktop/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  nativeBuildInputs = with pkgs; [pkg-config];
> +  buildInputs = with pkgs; [openssl];
> +
> +  OPENSSL_NO_VENDOR = 1;
> +  PKG_CONFIG_PATH = "${pkgs.openssl.dev}/lib/pkgconfig";
> +
> +  cargoHash = "sha256-F4yVcDmw9HMGzpALjwqu8J0Z7brLT8sUxpp/5bP1oHs=";
> +}

Please add the missing `meta` block:
```suggestion
  meta = {
    description = "llm usage monitor in terminal";
    homepage = "https://crates.io/crates/toktop";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ /* consider  adding yourself :) */ ];
  };
```
