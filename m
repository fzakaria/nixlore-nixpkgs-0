From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Sat, 11 Apr 2026 22:20:26 +0000
Message-ID: <504934.rc3068669183@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3068669183
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +
> +    dontNpmBuild = true;
> +
> +    postInstall = ''
> +      ln -s ${common}/lib/node_modules/common $out/lib/node_modules/Common
> +      ln -s ${docservice}/lib/node_modules/coauthoring $out/lib/node_modules/DocService
> +    '';
> +  });

There's a good argument to be made for moving these into separate packages, or at least separate files. This is what we did for stalwart (originally separate files, subsequently separate packages).
