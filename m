From: "jetjinser" <jetjinser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Wed, 08 Oct 2025 08:50:28 +0000
Message-ID: <427863.rc2413102446@nixpkgs.nixlore.dev>
In-Reply-To: <427863.rc2412442847@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.rc2412442847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2413102446
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isocline/package.nix b/pkgs/by-name/is/isocline/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp $src/include/*.h $out/include
> +
> +    ${lib.optionalString (!stdenv.hostPlatform.isMinGW) ''
> +      mv -t $out/bin example
> +    ''}
> +    ${lib.optionalString stdenv.hostPlatform.isMinGW ''
> +      mv -t $out/bin example.exe
> +    ''}

I just changed the name of the `example` executable to `isocline_demo`, to match `meta.mainProgram`. I guess this makes some sense, like `opencv_demo`?
