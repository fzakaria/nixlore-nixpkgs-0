From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.javaProperties: use structuredAttrs instead of passAsFile
Date: Mon, 15 Jun 2026 17:03:44 +0000
Message-ID: <530355.rc3415199260@nixpkgs.nixlore.dev>
In-Reply-To: <530355.patch.dfde99fd7005@nixpkgs.nixlore.dev>
References: <530355@nixpkgs.nixlore.dev> <530355.patch.dfde99fd7005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530355#discussion_r3415199260
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/java-properties/default.nix b/pkgs/pkgs-lib/formats/java-properties/default.nix
> @@ -106,13 +106,14 @@ in
>                #    general.
>  
>                preferLocalBuild = true;
> -              passAsFile = [ "value" ];
>                value = builtins.toJSON value;

Again, if `value` must be non-null, then I'd prefer that `jq` reads `.value` from `$NIX_ATTRS_JSON_FILE` instead of passing in a JSON string.

If it is allowed to be null, then I'm on the fence whether it's better to pass in a JSON string or handle the "`.value` is missing" scenario.
