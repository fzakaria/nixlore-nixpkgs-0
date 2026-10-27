From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:15:37 +0000
Message-ID: <518105.rc4393643314@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393643314
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/package.nix b/pkgs/by-name/ak/akeyless/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +let
> +  version = "1.143.0";
> +
> +  completionSrc = fetchurl {
> +    url = "https://download.akeyless.io/Akeyless_Artifacts/Linux/CLI/akeyless.bash_completion";
> +    hash = "sha256-ZNS8FWcBwu7QFtH7joJiAWctuA8Ny7SGXRmlBbrxaQo=";
> +  };
> +

This URL isn't versioned, so it fails the same way as the binaries (see L17-30): the day upstream changes the file, the hash breaks.

It hasn't changed since you opened the PR, but `update.sh` should still refresh it.

Moving it to `passthru` (see L57) makes it reachable as `akeyless.completionSrc`, so `update-source-version --source-key=completionSrc` can update it.


```suggestion
```
