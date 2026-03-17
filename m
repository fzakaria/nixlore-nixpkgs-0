From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obdautodoctor: init at 5.1.8
Date: Tue, 17 Mar 2026 14:05:55 +0000
Message-ID: <500692.rc2947030261@nixpkgs.nixlore.dev>
In-Reply-To: <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
References: <500692@nixpkgs.nixlore.dev> <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500692#discussion_r2947030261
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obdautodoctor/package.nix b/pkgs/by-name/ob/obdautodoctor/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  libs = [
> +    stdenv.cc.cc.lib
> +    kdePackages.qtbase
> +    bluez
> +  ];
> +in
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
`rec` is no longer preferred (see https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370)
