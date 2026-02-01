From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: 146.0.1 -> 147.0.1
Date: Sun, 01 Feb 2026 12:28:21 +0000
Message-ID: <485645.rc2751155912@nixpkgs.nixlore.dev>
In-Reply-To: <485645.rc2750322850@nixpkgs.nixlore.dev>
References: <485645@nixpkgs.nixlore.dev> <485645.rc2750322850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485645#discussion_r2751155912
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
> @@ -29,6 +29,11 @@ let
>          # The file to be patched is different from firefox's `no-buildconfig-ffx90.patch`.
>          (if lib.versionOlder version "140" then ./no-buildconfig.patch else ./no-buildconfig-tb140.patch)
>        ];
> +      # FIXME: let's hope that upstream will fix this soon and we can drop this hack again.
> +      # https://bugzilla.mozilla.org/show_bug.cgi?id=2006630
> +      extraPostPatch = lib.optionalString (lib.versionAtLeast version "147") ''
> +        find . -name .cargo-checksum.json | xargs sed 's/"[^"]*\.gitmodules":"[a-z0-9]*",//g' -i

I chose the easy route, especially as it's assumed to be just a short-term fix.  Feel free to improve, though.
