From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-aliases: cleanup and keep sorted
Date: Tue, 28 Oct 2025 12:55:18 +0000
Message-ID: <456439.rc2469476744@nixpkgs.nixlore.dev>
In-Reply-To: <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
References: <456439@nixpkgs.nixlore.dev> <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456439#discussion_r2469476744
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -98,7 +98,7 @@ mapAliases {
>    CommonMark = throw "'CommonMark' has been renamed to/replaced by 'commonmark'" commonmark; # Converted to throw 2025-10-28
>    ConfigArgParse = throw "'ConfigArgParse' has been renamed to/replaced by 'configargparse'" configargparse; # Converted to throw 2025-10-28
>    configshell = throw "'configshell' has been renamed to/replaced by 'configshell-fb'" configshell-fb; # Converted to throw 2025-10-28
> -  cryptography_vectors = throw "'cryptography_vectors' has been renamed to/replaced by '"cryptography_vectors'" "cryptography_vectors; # Converted to throw 2025-10-28
> +  cryptography_vectors = throw "'cryptography_vectors' has been renamed to/replaced by 'cryptography-vectors'" cryptography-vectors; # Converted to throw 2025-10-28

It would be good to move the fixes in `python-aliases: remove alisases not catched by script` *before* the automated commits, so that automation can then do the proper thing.

The problem in this specific line is that there was a `throw` missing before - this line should have been removed automatically.
