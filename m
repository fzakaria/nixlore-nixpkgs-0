From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: Remove usage of AUR from packages marked as secure
Date: Tue, 04 Aug 2026 19:14:50 +0000
Message-ID: <549179.rc3715475506@nixpkgs.nixlore.dev>
In-Reply-To: <549179.rc3715325179@nixpkgs.nixlore.dev>
References: <549179@nixpkgs.nixlore.dev> <549179.rc3715325179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179#discussion_r3715475506
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation {
>      description = "Pass mouse wheel commands to secondary screens (screen, less, nano, etc)";
>      homepage = "https://aur.archlinux.org/packages/urxvt-vtwheel";
>      license = lib.licenses.mit;
> +    knownVulnerabilities = [ "using a package soure from a compromised upstream (AUR)" ];

I (personally) don't really want to add tooling to check for that. There are only 3 packages in nixpkgs right now, and I think it would be reasonable to expect them all to just use proper upstream package sources instead of a third-party package source with no oversight.

But that's just my personal opinion.
