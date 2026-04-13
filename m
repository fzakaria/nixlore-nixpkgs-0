From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Mon, 13 Apr 2026 14:01:18 +0000
Message-ID: <505206.rc3073497904@nixpkgs.nixlore.dev>
In-Reply-To: <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev> <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#discussion_r3073497904
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/okapi-ed/package.nix b/pkgs/by-name/ok/okapi-ed/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  inherit src version;
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/okapi \

nit: `makeBinaryWrapper` is preferred ofer `makeWrapper`. Is there a specific reason why you're using `makeWrapper`?
