From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 13:31:44 +0000
Message-ID: <475836.rc2679545944@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2679545944
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
> @@ -253,4 +256,61 @@ in
> [...]
> +      if !strings.isStringLike credential then
> +        with lists.findSingle ({ value, ... }: strings.isStringLike value)
> +          (throw "Credential option must be given")
> +          (throw "Credential option must be singular")
> +          (attrsets.mapAttrsToList attrsets.nameValuePair credential);
> +        {
> +          id = builtins.head (builtins.split ":" "${value}");
> +          serviceConfig.${name} = "${value}";

I'm really having a hard time even understanding what this function is trying to achieve. I'm sorry.

E.g. where is `${name}` coming from here?  It's also unclear why  we are magically doing either `LoadcredentialEncrypted` and `LoadCredential`. In general could you try explain my what exactly this function is trying to abstract? I really can't figure it out from reading.

From what I can gather: We're generating a `serviceConfig` block based on some naming convention that says if there is a string like "a:b` its an encrypted credential and else not? This seems a strange convention to me and idk if it's a useful abstraction.  Renaming credentials has nothing to do with encrypted or not encrypted.  This seems like a very magic convention to me.
