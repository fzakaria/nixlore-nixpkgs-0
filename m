From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holo-cli: 0.5.0-unstable-2025-09-22 -> 0.5.0-unstable-2026-03-15
Date: Sat, 28 Mar 2026 20:13:19 +0000
Message-ID: <504411.rc3005266012@nixpkgs.nixlore.dev>
In-Reply-To: <504411.patch.01f56714cdc9@nixpkgs.nixlore.dev>
References: <504411@nixpkgs.nixlore.dev> <504411.patch.01f56714cdc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504411#discussion_r3005266012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
> @@ -2,26 +2,52 @@
> [...]
>  
> -  cargoHash = "sha256-bsoxWjOMzRRtFGEaaqK0/adhGpDcejCIY0Pzw1HjQ5U=";
> -  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +  # cargo lock is outdated
> +  cargoPatches = [
> +    # https://github.com/holo-routing/holo-cli/pull/31
> +    (fetchpatch2 {
> +      url = "https://github.com/holo-routing/holo-cli/commit/8e282c056f7d3cc00c1f1b544659f94c150e72e9.patch?full_index=1";

Since this is not merged, we must vendor the patch.
