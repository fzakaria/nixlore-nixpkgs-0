From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: use zstd distribution and bump to 2.1.251
Date: Mon, 31 Aug 2026 07:14:56 +0000
Message-ID: <556673.rc3892423648@nixpkgs.nixlore.dev>
In-Reply-To: <556673.patch.a96171f71f0a@nixpkgs.nixlore.dev>
References: <556673@nixpkgs.nixlore.dev> <556673.patch.a96171f71f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556673#discussion_r3892423648
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -6,31 +6,33 @@
> [...]
> -  platformManifestEntry = manifest.platforms.${platformKey};
> +  zstPlatform = zstManifest.platforms.${platformKey};
> +  plainPlatform = plainManifest.platforms.${platformKey};
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "claude-code";
> -  inherit (manifest) version;
> +  inherit (zstManifest) version;

```suggestion
  inherit (manifest) version;
```
