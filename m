From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:16:48 +0000
Message-ID: <518105.rc4393654576@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393654576
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/package.nix b/pkgs/by-name/ak/akeyless/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  pname = "akeyless";
> +  inherit version;
> +
> +  src = fetchurl (
> +    srcs.${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}")
> +  );

Pin the URL to the version. Since 1.151.0, every release folder on S3 also has a `SHA256SUMS` file, which `update.sh` can use.

```suggestion
  src = fetchurl {
    url = "https://akeyless-cli.s3.us-east-2.amazonaws.com/cli/${finalAttrs.version}/cli-${source.suffix}";
    inherit (source) hash;
  };
```
