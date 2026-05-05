From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Tue, 05 May 2026 06:16:52 +0000
Message-ID: <443747.rc3186387931@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3186387931
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    sed -E -i '/^\s+(chown|chmod)/d' Makefile.in
> +  '';
> +
> +  configureFlags = [
> +    "--prefix=/"
> +    "--gopherroot=/share/gophernicus/gopher"

```suggestion
    "--gopherroot=/share/gophernicus/gopher"
    "--os=${
      if stdenv.hostPlatform.isDarwin then
        "mac"
      else if stdenv.hostPlatform.isLinux then
        "linux"
      else if stdenv.hostPlatform.isBSD then
        "freebsd"
      else
        "autodetected"
    }"
```
