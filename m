From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Fri, 20 Feb 2026 10:18:56 +0000
Message-ID: <489388.rc2832453771@nixpkgs.nixlore.dev>
In-Reply-To: <489388.rc2830789306@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev> <489388.rc2830789306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#discussion_r2832453771
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdarr-server/package.nix b/pkgs/by-name/td/tdarr-server/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tdarr-server";
> +  version = "2.58.02";
> +
> +  src = fetchzip {
> +    url = "https://storage.tdarr.io/versions/${finalAttrs.version}/${platform}/Tdarr_Server.zip";
> +    sha256 = hashes.${platform};

```nix
sha256 = hashes.${platform} or (throw "Unsupported platform: ${platform}");
```
should do the trick
