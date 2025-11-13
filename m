From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {catala,catala-lsp,catala-format}: Init at 1.0.0
Date: Thu, 13 Nov 2025 16:12:17 +0000
Message-ID: <451934.rc2524074504@nixpkgs.nixlore.dev>
In-Reply-To: <451934.patch.eb9af1c1c674@nixpkgs.nixlore.dev>
References: <451934@nixpkgs.nixlore.dev> <451934.patch.eb9af1c1c674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451934#discussion_r2524074504
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catala/package.nix b/pkgs/by-name/ca/catala/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  ++ lib.optionals javaSupport [ jdk21_headless ];
> +
> +  meta = with lib; {
> +    description = "Domain-specific language for deriving faithful-by-construction algorithms from legislative texts";
> +    homepage = "https://catala-lang.org/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mrdev023 ];
> +  };

(ah this wasn't submitted with the rest of the review so posting it standalone)


```suggestion
  meta = {
    description = "Domain-specific language for deriving faithful-by-construction algorithms from legislative texts";
    homepage = "https://catala-lang.org/";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [
      mrdev023
      jk
    ];
  };
```

Please don't add more `with lib;` usage as we're trying to phase it out :)
Also I'm happy to help maintain this with you if you'd like.
