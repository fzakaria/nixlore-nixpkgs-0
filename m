From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustfs: init at 1.0.0-beta.3
Date: Thu, 21 May 2026 13:01:23 +0000
Message-ID: <522627.rc3281330102@nixpkgs.nixlore.dev>
In-Reply-To: <522627.patch.b311ef929bb1@nixpkgs.nixlore.dev>
References: <522627@nixpkgs.nixlore.dev> <522627.patch.b311ef929bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522627#discussion_r3281330102
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  meta = {
> +    description = "A distributed object storage system written in Rust";
> +    homepage = "https://github.com/rustfs/rustfs";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.majinghe ];
> +    mainProgram = "rustfs";
> +    platforms = platforms.unix;
> +  };

Otherwise it fails to eval.

```suggestion
  meta = {
    description = "A distributed object storage system written in Rust";
    homepage = "https://github.com/rustfs/rustfs";
    license = licenses.asl20;
    maintainers = with lib.maintainers; [ majinghe ];
    mainProgram = "rustfs";
    platforms = platforms.unix;
  };
```
