From: "Seeker0472" <Seeker0472@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior3: fix build with system SQLite
Date: Tue, 10 Nov 2026 04:03:49 +0000
Message-ID: <585295.rc4521005975@nixpkgs.nixlore.dev>
In-Reply-To: <585295.rc4510525501@nixpkgs.nixlore.dev>
References: <585295@nixpkgs.nixlore.dev> <585295.rc4510525501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585295#discussion_r4521005975
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
> @@ -39,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-vNi/gVzIzTXuuPkWNimDwPJG7COWJATzGaT6J4UrrTk=";
>    };
>    patches = [
> +    # Nixpkgs-specific: cargoSetupHook selects system SQLite, so propagate
> +    # its link dependency through the CMake/Rust bridge as well.
> +    ./use-system-sqlite.patch

Yes, I think so
Maybe we need wait for the next release that includes it and update the Nixpkgs package then
