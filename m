From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] love: modernize build system and fix darwin runtime issues
Date: Sun, 28 Sep 2025 07:04:20 +0000
Message-ID: <446288.rc2384760525@nixpkgs.nixlore.dev>
In-Reply-To: <446288.patch.e0d9e2328c7f@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev> <446288.patch.e0d9e2328c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288#discussion_r2384760525
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
> @@ -31,64 +30,110 @@ stdenv.mkDerivation rec {
> [...]
> +    homepage = "https://love2d.org/";
> +    license = licenses.zlib;
> +    platforms = platforms.unix;
>      mainProgram = "love";
> -    license = lib.licenses.zlib;
> -    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> -    maintainers = [ lib.maintainers.raskin ];
> +    maintainers = with maintainers; [

```suggestion
    maintainers = with lib.maintainers; [
```
