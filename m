From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Sun, 11 Jan 2026 14:24:47 +0000
Message-ID: <474068.rc2679611692@nixpkgs.nixlore.dev>
In-Reply-To: <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2679611692
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    homepage = "https://github.com/darksworm/argonaut";
> +    changelog = " https://github.com/darksworm/argonaut/releases/tag/v ${finalAttrs.version}";
> +    license = licenses.gpl3Only;
> +    mainProgram = "argonaut";
> +    maintainers = with lib.maintainers; [
> +      ehrenschwan-gh
> +    ];
> +  };

Since `lib` is already its own import, I'd recommend using it directly.


```suggestion
  meta = {
    description = "Keyboard-first terminal UI for Argo CD";
    homepage = "https://github.com/darksworm/argonaut";
    changelog = "https://github.com/darksworm/argonaut/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.gpl3Only;
    mainProgram = "argonaut";
    maintainers = with lib.maintainers; [ ehrenschwan-gh ];
  };
```
