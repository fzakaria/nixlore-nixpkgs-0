From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 23 Oct 2025 19:33:24 +0000
Message-ID: <440052.rc2456950357@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2456950357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/update-script.nix b/pkgs/by-name/co/concourse/update-script.nix
> @@ -0,0 +1,43 @@
> [...]
> +    [aarch64-darwin]=https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-darwin-arm64.tgz
> +  )
> +
> +  printf "version-map = {\n"
> +  for target in "''${!targets[@]}"; do
> +    url=''${targets[$target]}
> +    prefetch=$(nix --extra-experimental-features nix-command store prefetch-file --unpack --json --hash-type sha256 $url)
> +    hash=$(${jq}/bin/jq -r '.hash' <<< "$prefetch")

```suggestion
    hash=$(jq -r '.hash' <<< "$prefetch")
```
