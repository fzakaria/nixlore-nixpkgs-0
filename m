From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior3: fix build with system SQLite
Date: Mon, 09 Nov 2026 07:59:12 +0000
Message-ID: <585295.rc4510525501@nixpkgs.nixlore.dev>
In-Reply-To: <585295.patch.5884fa73e311@nixpkgs.nixlore.dev>
References: <585295@nixpkgs.nixlore.dev> <585295.patch.5884fa73e311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585295#discussion_r4510525501
X-GitHub-Login: doronbehar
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

This is not nixpkgs specific IMO. See:

- https://github.com/GothenburgBitFactory/taskwarrior/pull/4223

Let's give upstream a day or two to reply, and use `fetchpatch` with a link to the PR if upstream is neutral / positive about my patch.
