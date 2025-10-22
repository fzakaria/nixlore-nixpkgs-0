From: "adeci" <adeci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: anonymized telemetry opt-in out -> opt-in
Date: Wed, 22 Oct 2025 03:41:34 +0000
Message-ID: <453959.rc2450330428@nixpkgs.nixlore.dev>
In-Reply-To: <453959.rc2450284378@nixpkgs.nixlore.dev>
References: <453959@nixpkgs.nixlore.dev> <453959.rc2450284378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453959#discussion_r2450330428
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -93,6 +93,11 @@ buildPythonPackage rec {
>      # Nixpkgs is taking the version from `chromadb_rust_bindings` which is versioned independently
>      substituteInPlace pyproject.toml \
>        --replace-fail "dynamic = [\"version\"]" "version = \"${version}\""
> +
> +    # Flip anonymized telemetry to opt in versus current opt-in out for privacy

That is definitely a good question, I did check around and found multiple other nixpkgs PRs that were merged which addressed this push for telemetry as an opt-in state as opposed to opt-out by default.
A few for reference: #426771 #406376 #450822.

Additionally there is the discussion via https://discourse.nixos.org/t/update-on-telemetry/60777 about wanting to "leave the decision to patch out telemetry logic to package maintainers". 

That being said, I'm not sure and any other input would be great, thanks for checking this out!
