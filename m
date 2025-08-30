From: "vv01f" <vv01f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raccoin: init at 0.2.0
Date: Sat, 30 Aug 2025 10:45:37 +0000
Message-ID: <437949.rc2311897668@nixpkgs.nixlore.dev>
In-Reply-To: <437949.rc2307884469@nixpkgs.nixlore.dev>
References: <437949@nixpkgs.nixlore.dev> <437949.rc2307884469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437949#discussion_r2311897668
X-GitHub-Login: vv01f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  #checkPhase = ''
> +  #  cargo test --lib -- --nocapture
> +  #'';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/raccoin \
> +      --set-default SLINT_BACKEND winit \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath allDeps}

found another possibility that does not need a subset of buildinputs and still resolves the problem.
