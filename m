From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcue-lang: init at 0-unstable-2025-11-12
Date: Thu, 20 Nov 2025 14:23:38 +0000
Message-ID: <461490.rc2546261581@nixpkgs.nixlore.dev>
In-Reply-To: <461490.patch.310b22e61527@nixpkgs.nixlore.dev>
References: <461490@nixpkgs.nixlore.dev> <461490.patch.310b22e61527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461490#discussion_r2546261581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcue-lang/package.nix b/pkgs/by-name/li/libcue-lang/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  vendorHash = "sha256-iZhICV5FpkJyHl42gP0rPrxobHKFId54sVVES7JZR9E=";
> +
> +  env.CGO_ENABLED = "1";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    go build -buildmode=c-shared -o libcue.${shared_lib_extension} -v .

```suggestion
    go build -buildmode=c-shared -o libcue.${stdenv.hostPlatform.extensions.sharedLibrary} -v .
```
