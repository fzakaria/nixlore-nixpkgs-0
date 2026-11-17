From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove unused let in definitions
Date: Tue, 17 Nov 2026 16:27:30 +0000
Message-ID: <478796.rc4602523976@nixpkgs.nixlore.dev>
In-Reply-To: <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev> <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796#discussion_r4602523976
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -47,9 +47,7 @@ lib.extendMkDerivation {
>      # 2. Configuration Source: When declaring the plugin in a Packer template, the `source`
>      #    attribute must match this GitHub address format (e.g.: "github.com/$OWNER/$TYPE")
>      let
> -      _ = lib.assertMsg (
> -        src ? repo && src ? owner && src ? githubBase
> -      ) "mk-packer-plugin: fetchFromGitHub is currently the only supported fetcher";

This is an accidentally missed assert; we should fix it rather than dropping it. Or maybe the fact it was inoperative means its just junk.
