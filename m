From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Tue, 29 Sep 2026 23:19:52 +0000
Message-ID: <557438.rc4139304227@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r4139304227
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      cp -r dist $out
> +
> +      runHook postInstall
> +    '';
> +  });
> +
> +  vendorHash = "sha256-PT86WEJbj2WxYZdxB5SyZRwO/MyWFV3wB+C/LYxK7ZU=";
> +

```suggestion
  vendorHash = "sha256-PT86WEJbj2WxYZdxB5SyZRwO/MyWFV3wB+C/LYxK7ZU=";

  subPackages = [ "cmd/upbrr" ];

```
Only builds the actual `upbrr` instead of the extra dev tools.
