From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raccoin: init at 0.2.0
Date: Thu, 28 Aug 2025 16:06:06 +0000
Message-ID: <437949.rc2307884469@nixpkgs.nixlore.dev>
In-Reply-To: <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
References: <437949@nixpkgs.nixlore.dev> <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437949#discussion_r2307884469
X-GitHub-Login: acid-bong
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

```suggestion
      --set-default SLINT_BACKEND winit
```
no need to set ld path, as the program is already compiled with all the necessary libs
