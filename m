From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: fix errors in watcher backend
Date: Thu, 22 Oct 2026 08:31:52 +0000
Message-ID: <577232.rc4346174949@nixpkgs.nixlore.dev>
In-Reply-To: <577232.patch.e3ffb782f4e3@nixpkgs.nixlore.dev>
References: <577232@nixpkgs.nixlore.dev> <577232.patch.e3ffb782f4e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577232#discussion_r4346174949
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -164,7 +164,12 @@ stdenv.mkDerivation (finalAttrs: {
>        wrapArgs+=(--prefix PATH : ${lib.makeBinPath [ sysctl ]})
>      ''}
>      ${lib.optionalString stdenv.hostPlatform.isLinux ''
> -      wrapArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ wayland ]})
> +      wrapArgs+=(--prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          stdenv.cc.cc.lib

```suggestion
          stdenv.cc.cc
```
`makeLibraryPath` already queries the `lib` output.
