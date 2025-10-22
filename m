From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.18.2 -> 0.19.4
Date: Wed, 22 Oct 2025 03:14:38 +0000
Message-ID: <454144.rc2450300763@nixpkgs.nixlore.dev>
In-Reply-To: <454144.patch.40c8149187de@nixpkgs.nixlore.dev>
References: <454144@nixpkgs.nixlore.dev> <454144.patch.40c8149187de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454144#discussion_r2450300763
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -56,10 +57,15 @@ buildDotnetModule (finalAttrs: {
> [...]
> -    # for some reason these tests fail (intermittently?) with a zero timestamp
> -    touch tests/NexusMods.UI.Tests/WorkspaceSystem/*.verified.png
> +  patches = [
> +    (fetchpatch2 {
> +      name = "Fix-SMAPI-installation.patch";
> +      url = "https://github.com/Nexus-Mods/NexusMods.App/pull/4026.patch?full_index=1";
> +      hash = "sha256-1LgFTi63fVhGUZXZtS6iD2yqd0RxhdpiXKtWMFNEoD4=";
> +    })

Backported the fix
