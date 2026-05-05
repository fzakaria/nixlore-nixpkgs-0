From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmer: 5.0.4 -> 7.1.0, add v8 support
Date: Tue, 05 May 2026 22:41:06 +0000
Message-ID: <516705.rc3191982779@nixpkgs.nixlore.dev>
In-Reply-To: <516705.rc3191140994@nixpkgs.nixlore.dev>
References: <516705@nixpkgs.nixlore.dev> <516705.rc3191140994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516705#discussion_r3191982779
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
> @@ -2,30 +2,77 @@
> [...]
> +          "v8-linux-amd64.tar.xz"
> +        else if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
> +          "v8-darwin-arm64.tar.xz"
> +        else
> +          throw "withV8 = true is not supported on ${stdenv.hostPlatform.system}";
> +    in
> +    stdenv.mkDerivation {
> +      name = "wasmer-v8-prebuilt-${v8Version}";

On `v8Prebuilt` as well, itself, despite not exposed as a top level attribute, should conform to the packaging guidelines.
