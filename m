From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: 2.3.2 -> 2.4.6
Date: Fri, 24 Apr 2026 10:17:44 +0000
Message-ID: <512794.rc3137021876@nixpkgs.nixlore.dev>
In-Reply-To: <512794.patch.30ee585c02df@nixpkgs.nixlore.dev>
References: <512794@nixpkgs.nixlore.dev> <512794.patch.30ee585c02df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512794#discussion_r3137021876
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
> @@ -35,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pkg-config
>      installShellFiles
>      writableTmpDirAsHomeHook
> +    protobuf

is `protobuf` needed to be executed at build time or is it just for users of `moon` at runtime?

If it's the 2nd then you might need something like this instead that'd ensure `protobuf` is available on the `PATH` at runtime
```
wrapProgram $out/bin/moon \
  --prefix PATH : ${lib.makeBinPath [ protobuf ]}
```
https://github.com/NixOS/nixpkgs/blob/b12141ef619e0a9c1c84dc8c684040326f27cdcc/pkgs/by-name/sk/skopeo/package.nix#L78-L80
