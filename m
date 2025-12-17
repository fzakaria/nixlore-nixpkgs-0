From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 17 Dec 2025 18:24:33 +0000
Message-ID: <435169.rc2628149271@nixpkgs.nixlore.dev>
In-Reply-To: <435169.rc2622187977@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.rc2622187977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2628149271
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p $out/lib
> +    mkdir -p $out/native
> +    mkdir -p $out/bin
> +    cp -r lib/* $out/lib
> +    cp -r native/* $out/native
> +    chmod +x kotlin-lsp.sh
> +    cp "kotlin-lsp.sh" "$out/kotlin-lsp.sh"
> +    ln -s $out/kotlin-lsp.sh $out/bin/kotlin-lsp

In that case, I suggest you change the installation to:
```shell
mkdir -p $out/bin $out/lib/kotlin-lsp
cp * $out/lib/kotlin-lsp
ln -s $out/lib/kotlin-lsp/kotlin-lsp.sh $out/bin/kotlin-lsp
```
Putting the distribution stuff in `$out/lib/<package>` is somewhat more conventional (if you look something like Ghidra, for example).
