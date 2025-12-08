From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Mon, 08 Dec 2025 01:52:59 +0000
Message-ID: <461391.rc2596818167@nixpkgs.nixlore.dev>
In-Reply-To: <461391.patch.a76d0f23d837@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.patch.a76d0f23d837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2596818167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -23,15 +25,65 @@ buildPythonPackage rec {
> [...]
> +      # Run Git before creating any files to avoid triggering false dirty suffix.
> +      (cd "$out/ion-c" && v="$(git describe --long --tags --dirty --match "v*")" && echo -n "$v" > .nixpkgs-patching-IONC_FULL_VERSION.txt)
> +
> +      echo "removing '.git' from $out..." >&2
> +
> +      # Extra check just feel a bit more comfortable before removal
> +      [[ -d "$out" ]]
> +

```suggestion
```
