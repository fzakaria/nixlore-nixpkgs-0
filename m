From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerion: mark as broken on darwin
Date: Sun, 20 Sep 2026 16:25:51 +0000
Message-ID: <565273.rc4057419418@nixpkgs.nixlore.dev>
In-Reply-To: <565273.rc4057400370@nixpkgs.nixlore.dev>
References: <565273@nixpkgs.nixlore.dev> <565273.rc4057400370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565273#discussion_r4057419418
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerion/package.nix b/pkgs/by-name/ae/aerion/package.nix
> @@ -99,5 +99,6 @@ buildGoModule {
>      license = lib.licenses.asl20;
>      mainProgram = "aerion";
>      maintainers = with lib.maintainers; [ curious ];
> +    broken = stdenv.hostPlatform.isDarwin;

Thanks for the review! Would it be helpful to document the suspected cause in the comment as a hint for future contributors? For example:

```Nix
# Never built on darwin since first introduction in nixpkgs
# Fails to link on Darwin with undefined `_OBJC_CLASS_$_UTType`
# (likely requires linking `UniformTypeIdentifiers.framework`)
broken = stdenv.hostPlatform.isDarwin;
```
