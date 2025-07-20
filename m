From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuatara: init at 1631040452-unstable-2025-04-29
Date: Sun, 20 Jul 2025 13:49:38 +0000
Message-ID: <426920.rc2217816165@nixpkgs.nixlore.dev>
In-Reply-To: <426920.patch.aee83dd48915@nixpkgs.nixlore.dev>
References: <426920@nixpkgs.nixlore.dev> <426920.patch.aee83dd48915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426920#discussion_r2217816165
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuatara/package.nix b/pkgs/by-name/tu/tuatara/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 -t $out/bin zig-out/bin/${finalAttrs.pname}
> +
> +    runHook postInstall
> +  '';

```suggestion
  nativeBuildInputs = [ zig_0_13.hook ];
```
And that's it, it already sets up build and install
