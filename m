From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add support for `libcxxhardeningfast` & `libcxxhardeningextensive` hardening flags
Date: Tue, 07 Oct 2025 13:44:01 +0000
Message-ID: <442945.rc2410693050@nixpkgs.nixlore.dev>
In-Reply-To: <442945.patch.2a45fd103974@nixpkgs.nixlore.dev>
References: <442945@nixpkgs.nixlore.dev> <442945.patch.2a45fd103974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442945#discussion_r2410693050
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
> @@ -41,15 +41,60 @@ let
> [...]
> -    writeCBinWithStdenv (
> -      writeText "main.cpp" ''
> -        #if${if expectDefined then "n" else ""}def _GLIBCXX_ASSERTIONS
> -        #error "Expected _GLIBCXX_ASSERTIONS to be ${if expectDefined then "" else "un"}defined"
> -        #endif
> -        int main() {}
> -      ''
> +    expectDefined: stdenv': env:

`env` is misleading

```suggestion
    expectDefined: stdenv': derivationArgs:
```
