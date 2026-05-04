From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfrida-core: 17.9.1 -> 17.15.3
Date: Mon, 04 May 2026 13:25:04 +0000
Message-ID: <516415.rc3181848223@nixpkgs.nixlore.dev>
In-Reply-To: <516415.patch.89aeaa1b09c9@nixpkgs.nixlore.dev>
References: <516415@nixpkgs.nixlore.dev> <516415.patch.89aeaa1b09c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516415#discussion_r3181848223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfrida-core/package.nix b/pkgs/by-name/li/libfrida-core/package.nix
> @@ -46,20 +25,52 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      export PATH="${
> +        lib.makeBinPath [
> +          curl
> +          jq
> +          common-updater-scripts
> +        ]
> +      }"
> +      NEW_VERSION=$(curl --silent https://api.github.com/repos/frida/frida/releases/latest | jq '.tag_name' --raw-output)

```suggestion
      NEW_VERSION=$(curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/frida/frida/releases/latest | jq '.tag_name' --raw-output)
```
