From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Thu, 12 Mar 2026 12:42:47 +0000
Message-ID: <497181.rc2924374387@nixpkgs.nixlore.dev>
In-Reply-To: <497181.rc2900032265@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev> <497181.rc2900032265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#discussion_r2924374387
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl-lsp/package.nix b/pkgs/by-name/pk/pkl-lsp/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,lib/pkl-lsp}
> +    cp build/libs/pkl-lsp-*.jar $out/lib/pkl-lsp/pkl-lsp.jar
> +
> +    makeWrapper ${lib.getExe jdk} $out/bin/pkl-lsp \
> +      --add-flags "-jar $out/lib/pkl-lsp/pkl-lsp.jar"

I guess:
```bash
mkdir -p build/repos
cp -r $treeSitterSrc build/repos/tree-sitter
cp -r $treeSitterPklSrc build/repos/tree-sitter-pkl
chmod +w -R build/repos/*
```

But `install` can't replicate `cp -r`, so not a lot to win there :p
