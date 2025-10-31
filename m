From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Fri, 31 Oct 2025 10:04:17 +0000
Message-ID: <451380.rc2480846053@nixpkgs.nixlore.dev>
In-Reply-To: <451380.r3403462755@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.r3403462755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2480846053
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -257,6 +257,7 @@ mapAliases {
>    mkdocs-macros = mkdocs-macros-plugin; # added 2025-09-02
>    mkdocs-minify = throw "'mkdocs-minify' has been renamed to/replaced by 'mkdocs-minify-plugin'"; # Converted to throw 2025-10-29
>    mne-python = throw "'mne-python' has been renamed to/replaced by 'mne'"; # Converted to throw 2025-10-29
> +  mpris-server = throw "mpris-server was removed because it is unused"; # added 2025-10-30

So, i have looked at the [release schedule](https://github.com/NixOS/nixpkgs/issues/443568), and breaking changes are restricted now.
There might be users outside nixpkgs using this library, and removing it is a breaking change.

This means i can't reasonably merge this now.
There is three ways to deal with this:

1.  get a freeze exemption from release managers, 
2. wait for after branch-of
3. don't do the drop in here, but do the upgrade. Do the drop after branch-of when breaking changes are unrestricted.

I would personally prefer option #3, which would entail removing the last commit from this PR and just merging, then adding that single commit to a draft PR with `waiting-for: branch-of` tag and merging that later.
