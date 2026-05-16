From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sat, 16 May 2026 23:24:37 +0000
Message-ID: <507754.rc3253720610@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3253562845@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3253562845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3253720610
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,275 @@
> [...]
> +  preCheck = ''
> +    cd ${finalAttrs.cargoRoot}
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    export DYLD_LIBRARY_PATH="${finalAttrs.env.ORT_LIB_LOCATION}''${DYLD_LIBRARY_PATH:+:''${DYLD_LIBRARY_PATH}}"
> +  '';
> +
> +  # Skip broken tests

Thank you so much for this!!! Your diligence is difficult sometimes but makes me a better self-reviewer of my own code!
