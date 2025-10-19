From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui-ng: only build native arch on darwin
Date: Sun, 19 Oct 2025 22:19:53 +0000
Message-ID: <451014.rc2443520628@nixpkgs.nixlore.dev>
In-Reply-To: <451014.patch.c4e8a975f66d@nixpkgs.nixlore.dev>
References: <451014@nixpkgs.nixlore.dev> <451014.patch.c4e8a975f66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451014#discussion_r2443520628
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libui-ng/package.nix b/pkgs/by-name/li/libui-ng/package.nix
> @@ -21,9 +21,14 @@ stdenv.mkDerivation {
> [...]
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin (
> +    lib.optionalString stdenv.hostPlatform.isAarch64 ''
> +      substituteInPlace meson.build --replace-fail "'-arch', 'x86_64', " ""
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isx86_64 ''
> +      substituteInPlace meson.build --replace-fail ", '-arch', 'arm64'" ""
> +    ''
> +  );

```suggestion
  postPatch = ''
    substituteInPlace meson.build \
      --replace-fail "'-arch', 'x86_64', '-arch', 'arm64'" ""
  '';
```
