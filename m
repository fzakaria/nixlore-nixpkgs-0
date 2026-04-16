From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Thu, 16 Apr 2026 15:59:00 +0000
Message-ID: <498932.rc3094576518@nixpkgs.nixlore.dev>
In-Reply-To: <498932.patch.a64df99abac4@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev> <498932.patch.a64df99abac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932#discussion_r3094576518
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -214,22 +214,24 @@ rec {
>            pkgs.brotli
>            pkgs.python3
>          ];
> -        passAsFile = [ "options" ];
>          options = builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix);

Now that we have structured attrs, we could pass the "options json" in as an actual attrset. We would need to recursively remove string context and/or derivations, though. The buildscript can then just read `.options` from `NIX_ATTRS_JSON_FILE`.

The main advantage is that the derivation becomes much more inspectable, extensible, etc.
