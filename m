From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffi-wasm: init at 20260905
Date: Mon, 23 Nov 2026 10:36:53 +0000
Message-ID: <561449.rc4664600186@nixpkgs.nixlore.dev>
In-Reply-To: <561449.patch.fc3466c141ac@nixpkgs.nixlore.dev>
References: <561449@nixpkgs.nixlore.dev> <561449.patch.fc3466c141ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561449#discussion_r4664600186
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5944,7 +5944,15 @@ with pkgs;
> [...]
> +  # wasm32-wasi uses a limited libffi implementation because upstream libffi's wasm backend requires Emscripten.
> +  libffi =
> +    if stdenv.hostPlatform.isDarwin then
> +      darwin.libffi
> +    else if stdenv.hostPlatform.isWasi && stdenv.hostPlatform.is32bit then
> +      libffi-wasm
> +    else
> +      libffiReal;

@sternenseemann So this is the only part you object to? We could add it to the haskell world only in some way though?
