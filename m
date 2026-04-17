From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Fri, 17 Apr 2026 12:24:54 +0000
Message-ID: <489526.rc3100228637@nixpkgs.nixlore.dev>
In-Reply-To: <489526.patch.5898d99924c1@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev> <489526.patch.5898d99924c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#discussion_r3100228637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
> @@ -1,12 +1,169 @@
> [...]
> +      decode = "base64 -d";
> +      revert = true;
> +      includes = [ "build/config/compiler/BUILD.gn" ];
> +      hash = "sha256-0yEK66IEyS8xABDHY4W8oIvl4Ga1JfL1wxQy8PhXyqI=";
> +    })
> +    ./librusty_v8_revert_-fno-lifetime-dse.patch
> +  ]
> +  ++ lib.optional stdenv.targetPlatform.isDarwin [

```suggestion
  ++ lib.optionals stdenv.targetPlatform.isDarwin [
```
