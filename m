From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usagi: init at 1.3.0
Date: Sun, 16 Aug 2026 20:39:47 +0000
Message-ID: <553332.rc3792770684@nixpkgs.nixlore.dev>
In-Reply-To: <553332.r4947261427@nixpkgs.nixlore.dev>
References: <553332@nixpkgs.nixlore.dev> <553332.r4947261427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553332#discussion_r3792770684
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usagi/package.nix b/pkgs/by-name/us/usagi/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  postFixup =
> +    if stdenv.hostPlatform.isLinux then
> +      ''
> +        patchelf --add-rpath ${lib.makeLibraryPath [ libglvnd ]} $out/bin/usagi
> +      ''
> +    else
> +      "";

```suggestion
  postFixup = lib.optionalString stdenv.hostPlatform.isLinux "patchelf --add-rpath ${lib.makeLibraryPath [ libglvnd ]} $out/bin/usagi"
```
Cleaner this way. Documentation: https://noogle.dev/f/lib/optionalString/
