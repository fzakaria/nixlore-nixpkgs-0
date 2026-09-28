From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.3.3 -> 1.6.0
Date: Mon, 28 Sep 2026 05:17:03 +0000
Message-ID: <450661.rc4118819334@nixpkgs.nixlore.dev>
In-Reply-To: <450661.patch.15232e7ad0f7@nixpkgs.nixlore.dev>
References: <450661@nixpkgs.nixlore.dev> <450661.patch.15232e7ad0f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450661#discussion_r4118819334
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
> @@ -19,28 +20,52 @@ buildGoModule {
> [...]
> +          # Upstream notes that this could be flaky, and it consistently fails for me.
> +          "TestReturnDirElement/Sort_by_Date"
> +
> +          # Tests fail with
> +          # ... `validations failed, error : file panel 1 error : invalid cursor : 0, element count : 0, layout info` ...
> +          "TestLayout"
> +        ]
> +        ++ lib.optionals stdenv.isDarwin [

```suggestion
        ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
