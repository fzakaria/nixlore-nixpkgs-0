From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] affine: update build scrpit to sync format with yarn-berry.fetchYarnBerryDeps
Date: Sun, 31 Aug 2025 18:47:58 +0000
Message-ID: <438960.rc2312585714@nixpkgs.nixlore.dev>
In-Reply-To: <438960.patch.7087390a90cc@nixpkgs.nixlore.dev>
References: <438960@nixpkgs.nixlore.dev> <438960.patch.7087390a90cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438960#discussion_r2312585714
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -49,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
>      inherit (finalAttrs) pname version src;
>      hash = "sha256-tRDc7Rky59Rh08QTNiG3yopErHJzARxN8BZGrSUECLE=";
>    };
> +
> +  # keep yarnOfflineCache same output style with offlineCache = yarn-berry.fetchYarnBerryDeps { inherit (finalAttrs) src missingHashes; hash = "" };
>    yarnOfflineCache = stdenvNoCC.mkDerivation {

remove `yarnOfflineCache` after `yarn-berry.fetchYarnBerryDeps` have same format with yarn cacheFolder.
