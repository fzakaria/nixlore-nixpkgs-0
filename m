From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Thu, 04 Dec 2025 19:32:48 +0000
Message-ID: <465906.rc2590320957@nixpkgs.nixlore.dev>
In-Reply-To: <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2590320957
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -166,20 +199,33 @@ in
> [...]
> +      if cfg.static then
> +        # In static mode, statically drop the files into an immutable /etc.
> +        lib.listToAttrs (
> +          lib.map (
> +            file:
> +            lib.nameValuePair file {
> +              source = "${userbornStaticFiles}/${file}";
> +              mode = if file == "shadow" then "0440" else "0444";

This should have the same permissions Userborn would otherwise set:
```suggestion
              mode = if file == "shadow" then "0000" else "0644";
```
