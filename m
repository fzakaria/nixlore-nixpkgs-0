From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle-lsp-plugin: init at 0.3.8
Date: Mon, 23 Mar 2026 06:32:12 +0000
Message-ID: <502397.rc2973138798@nixpkgs.nixlore.dev>
In-Reply-To: <502397.rc2973051504@nixpkgs.nixlore.dev>
References: <502397@nixpkgs.nixlore.dev> <502397.rc2973051504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502397#discussion_r2973138798
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/souffle-lsp-plugin/package.nix b/pkgs/by-name/so/souffle-lsp-plugin/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "souffle-lsp-plugin";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-tMdSGPr1IBXHT4U8HRE6WeZz8y3tPYyg26RAtrL/Nuo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gradle
> +    makeWrapper

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#shell-functions-and-utilities-ssec-stdenv-functions

> Using the makeBinaryWrapper implementation is usually preferred, as it creates a tiny compiled wrapper executable, that can be used as a shebang interpreter. This is needed mostly on Darwin, where shebangs cannot point to scripts, [due to a limitation with the execve-syscall](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working).
