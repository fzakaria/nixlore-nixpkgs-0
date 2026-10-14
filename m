From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Wed, 14 Oct 2026 14:26:24 +0000
Message-ID: <572291.rc4272073789@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4272073789
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -36,12 +36,12 @@
> [...]
> -  inherit (stdenv.hostPlatform) isDarwin isAarch64;
> +  inherit (stdenv.hostPlatform) isDarwin;
>  
>    bazelSystem = if isDarwin then "darwin" else "linux";
>  
>    # on aarch64 Darwin, `uname -m` returns "arm64"
> -  bazelArch = if isDarwin && isAarch64 then "arm64" else stdenv.hostPlatform.parsed.cpu.name;
> +  bazelArch = if isDarwin then "arm64" else stdenv.hostPlatform.parsed.cpu.name;

```suggestion
  bazelArch = if isDarwin then stdenv.hostPlatform.darwinArch else stdenv.hostPlatform.parsed.cpu.name;
```

The change is fine, but it probably always should have been this ….
