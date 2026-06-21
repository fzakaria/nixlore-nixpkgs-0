From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byterover-cli: init at 3.16.1
Date: Sun, 21 Jun 2026 04:38:02 +0000
Message-ID: <533625.rc3447912975@nixpkgs.nixlore.dev>
In-Reply-To: <533625.patch.05e303e5c0b0@nixpkgs.nixlore.dev>
References: <533625@nixpkgs.nixlore.dev> <533625.patch.05e303e5c0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533625#discussion_r3447912975
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byterover-cli/package.nix b/pkgs/by-name/by/byterover-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "byterover-cli";
> +  inherit version;
> +
> +  # Source build not feasible – @campfirein/byterover-packages (git submodule)
> +  # is not publicly accessible, blocking npm ci at dependency resolution.
> +  src = fetchurl {
> +    url = "https://storage.googleapis.com/brv-releases/versions/${version}/${commit}/brv-v${version}-${commit}-${archSuffix}.tar.gz";
> +    hash = builtins.getAttr stdenv.hostPlatform.system hashMap;

```suggestion
  src = fetchurl {
    url = "https://storage.googleapis.com/brv-releases/versions/${finalAttrs.version}/${finalAttrs.commit}/brv-v${finalAttrs.version}-${finalAttrs.commit}-${
      with stdenv.hostPlatform.node; "${platform}-${arch}"
    }.tar.gz";
    hash = finalAttrs.passthru.srcHash;

```
