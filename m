From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yffi: init at 0.24.0
Date: Wed, 13 Aug 2025 10:53:55 +0000
Message-ID: <433309.rc2272959672@nixpkgs.nixlore.dev>
In-Reply-To: <433309.patch.8ba1a8c882f4@nixpkgs.nixlore.dev>
References: <433309@nixpkgs.nixlore.dev> <433309.patch.8ba1a8c882f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433309#discussion_r2272959672
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yf/yffi/package.nix b/pkgs/by-name/yf/yffi/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $CXX -o yrs-ffi-tests -I $out/include -L $out/lib ./tests-ffi/main.cpp -lyrs

The reason we have this in installCheckPhase is that there doesn't seem to be an easy way to know where is the built library until it's installed.
