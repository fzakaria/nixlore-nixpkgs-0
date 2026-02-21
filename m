From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Sat, 21 Feb 2026 18:21:03 +0000
Message-ID: <491451.rc2836431852@nixpkgs.nixlore.dev>
In-Reply-To: <491451.rc2829807767@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev> <491451.rc2829807767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#discussion_r2836431852
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -281,6 +283,7 @@ buildNpmPackage (finalAttrs: {
>      # Copy package contents
>      mkdir -p $out/Applications
>      cp -r app/staging/Zotero.app $out/Applications/
> +    makeWrapper $out/Applications/Zotero.app/Contents/MacOS/zotero $out/bin/zotero

Nope, doesn't seem to be an issue with wrapping, I get the same error with the unwrapped binary.

I get further with `cp -a`, but then it gives me rpath issues:
```
 ./result/bin/zotero
dyld[45973]: Library not loaded: @rpath/libmozglue.dylib
  Referenced from: <4C4C44C9-5555-3144-A12C-5B137A377E06> /nix/store/m57sn12ck8j5nsp02sdfh0gcl797ybgm-zotero-8.0.2/bin/.zotero-wrapped
  Reason: tried: '/nix/store/m57sn12ck8j5nsp02sdfh0gcl797ybgm-zotero-8.0.2/bin/libmozglue.dylib' (no such file), '/nix/store/m57sn12ck8j5nsp02sdfh0gcl797ybgm-zotero-8.0.2/bin/libmozglue.dylib' (no such file)
Abort trap: 6              ./result/bin/zotero
```
`makeWrapper` certainly seems to be the most straightforward solution here...
