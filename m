From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Thu, 26 Mar 2026 23:26:33 +0000
Message-ID: <498942.rc2998217518@nixpkgs.nixlore.dev>
In-Reply-To: <498942.rc2997890870@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.rc2997890870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r2998217518
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/shelfmark.nix b/nixos/modules/services/misc/shelfmark.nix
> @@ -0,0 +1,147 @@
> [...]
> +    };
> +
> +    systemd.tmpfiles.rules =
> +      let
> +        ingestIsUnderState = lib.hasPrefix "/var/lib/shelfmark" cfg.ingestDir;
> +      in
> +      lib.optionals ingestIsUnderState [
> +        "d '${cfg.ingestDir}' 0750 - - - -"

Yeah, the tmpfiles rule probably wouldn't work through the `/var/lib/private/shelfmark` symlink. Moot now since I dropped `ingestDir` and the tmpfiles rule entirely per your other comment.
