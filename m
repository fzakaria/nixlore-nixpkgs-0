From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: migrate to by-name
Date: Tue, 09 Jun 2026 14:18:12 +0000
Message-ID: <529731.rc3381354409@nixpkgs.nixlore.dev>
In-Reply-To: <529731.rc3381099454@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev> <529731.rc3381099454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731#discussion_r3381354409
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoofer-gui/package.nix b/pkgs/by-name/sp/spoofer-gui/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +  ...
> +}@args:
> +
> +spoofer.override (
> +  {
> +    withGUI = true;
> +  }
> +  // removeAttrs args [ "spoofer" ]

I think it's the standard way now... I thought so too at first but I don't think it's actually that bad now. Essentially just passing through all user input to the overrides.
