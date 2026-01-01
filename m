From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proton-pass-cli: init at 1.3.2
Date: Thu, 01 Jan 2026 18:04:03 +0000
Message-ID: <475464.rc2656524919@nixpkgs.nixlore.dev>
In-Reply-To: <475464.patch.40a42a9342a1@nixpkgs.nixlore.dev>
References: <475464@nixpkgs.nixlore.dev> <475464.patch.40a42a9342a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475464#discussion_r2656524919
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      package = finalAttrs.finalPackage;
> +      command = "pass-cli --version";
> +    };
> +    updateScript = writeShellScript "update-version" ''
> +      set -euo pipefail
> +      ${lib.getExe curl} -fsSL -o pkgs/by-name/pr/proton-pass-cli/versions.json \
> +        https://proton.me/download/pass-cli/versions.json
> +    '';

I'm not sure if this is good way of updating packages. I use the `common-updater-scripts` for calculating the hashes ourselves, which is a pattern I observe regularly in Nixpkgs.
