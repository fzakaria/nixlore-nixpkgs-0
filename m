From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: enable tests
Date: Thu, 11 Dec 2025 02:56:27 +0000
Message-ID: <469469.rc2608935591@nixpkgs.nixlore.dev>
In-Reply-To: <469469.patch.600c38c8b2d5@nixpkgs.nixlore.dev>
References: <469469@nixpkgs.nixlore.dev> <469469.patch.600c38c8b2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469469#discussion_r2608935591
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
> @@ -17,8 +18,21 @@ buildGoModule rec {
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  checkFlags =
> +    let
> +      skippedTests = [
> +        "TestMountIndex" # FUSE does not work in sandbox
> +      ]
> +      ++ lib.optionals stdenv.isDarwin [

```suggestion
      ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
