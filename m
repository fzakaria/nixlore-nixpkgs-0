From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uncomment: init at 2.11.0
Date: Sat, 28 Feb 2026 19:54:13 +0000
Message-ID: <495069.rc2867826156@nixpkgs.nixlore.dev>
In-Reply-To: <495069.patch.56da524a5dca@nixpkgs.nixlore.dev>
References: <495069@nixpkgs.nixlore.dev> <495069.patch.56da524a5dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495069#discussion_r2867826156
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uncomment/package.nix b/pkgs/by-name/un/uncomment/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  checkFlags = [
> +    "--skip=grammar::loader::tests::test_is_compiled_cached"
> +    "--skip=grammar::loader::tests::test_is_grammar_cached"
> +    "--skip=grammar::loader::tests::test_git_loader_creation"
> +    "--skip=grammar::loader::tests::test_platform_library_extension"
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
```
