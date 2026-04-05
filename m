From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnparser: init at 1.14.2
Date: Sun, 05 Apr 2026 18:24:03 +0000
Message-ID: <506869.rc3037189646@nixpkgs.nixlore.dev>
In-Reply-To: <506869.patch.5e9b494b809c@nixpkgs.nixlore.dev>
References: <506869@nixpkgs.nixlore.dev> <506869.patch.5e9b494b809c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506869#discussion_r3037189646
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnparser/package.nix b/pkgs/by-name/gn/gnparser/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  subPackages = [ "gnparser" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/gnames/gnparser/ent/version.Version=${finalAttrs.version}"
> +  ];
> +

there's also a [manpage](https://github.com/gnames/gnparser/blob/main/man/gnparser.1) in there, let's install it too:
```suggestion
  nativeBuildInputs = [ installShellFiles ];
  
  postInstall = ''
    installManPage man/gnparser.1
  '';
```
