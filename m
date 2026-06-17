From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Wed, 17 Jun 2026 21:35:49 +0000
Message-ID: <531858.rc3431610257@nixpkgs.nixlore.dev>
In-Reply-To: <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev> <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858#discussion_r3431610257
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash-utility/package.nix b/pkgs/by-name/cr/crash-utility/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  buildFlags = [
> +    "lzo"
> +    "snappy"
> +    "zstd"
> +  ];
> +
> +  postInstall = ''

Because this derivation includes man/development files, we prefer to split the outputs to reduce the download size for regular users. (See #515268.) I believe in this case simply `outputs = [ "out" "dev" "man" ]` would be sufficient.
