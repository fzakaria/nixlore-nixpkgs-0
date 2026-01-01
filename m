From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repeater: init at 0.1.10
Date: Thu, 01 Jan 2026 10:02:59 +0000
Message-ID: <475831.rc2656236133@nixpkgs.nixlore.dev>
In-Reply-To: <475831@nixpkgs.nixlore.dev>
References: <475831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475831#discussion_r2656236133
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/repeat/package.nix b/pkgs/by-name/re/repeat/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  cargoHash = "sha256-xbH9TxepzOu0BDBUVn5nouRG8NS3eJ4gWzYfSsKxjAE=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  # https://github.com/shaankhosla/repeat/issues/18

Adding `nativeCheckInputs = [ writableTmpDirAsHomeHook ];` might fix this. Also please don't disable all tests, use `checkFlags = [ "--skip=xxx" ];` instead
