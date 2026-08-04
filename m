From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: Remove usage of AUR from packages marked as secure
Date: Tue, 04 Aug 2026 18:52:45 +0000
Message-ID: <549179.rc3715325179@nixpkgs.nixlore.dev>
In-Reply-To: <549179.patch.61b89f4d38d9@nixpkgs.nixlore.dev>
References: <549179@nixpkgs.nixlore.dev> <549179.patch.61b89f4d38d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179#discussion_r3715325179
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation {
>      description = "Pass mouse wheel commands to secondary screens (screen, less, nano, etc)";
>      homepage = "https://aur.archlinux.org/packages/urxvt-vtwheel";
>      license = lib.licenses.mit;
> +    knownVulnerabilities = [ "using a package soure from a compromised upstream (AUR)" ];

This does not really make sense to me. Just by the nature of AUR being a target for potential malicious updates to packages, the current package versions that we have (with their sources pinned down to a hash) do not really become insecure or vulnerable.

This package, for example, seems to only have two commits in the AUR (init in 2016, small update in 2020), and is just a tiny perl script. Maybe instead we should add an assertion that checks that `src` does not get accidentally updated without extra attention paid?
