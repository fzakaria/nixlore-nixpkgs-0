From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 19:57:55 +0000
Message-ID: <475836.rc2680174981@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2679545944@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2679545944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2680174981
X-GitHub-Login: eliasvasylenko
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

Yeah looking again the ${name} ${value} thing there is not clear at all. In my haze of throwing this together it looked nice and tidy but it took me a moment on revisiting to see what I was doing and it's only been a week which is a bad sign indeed. (Those vars come from the `with` binding on line 291, which lifts from from the `attrsets.nameValuePair`.)

And the reason things are shuffled around like this vs the existing implementation is that this is a generalisation which allows you to select LoadCredential/LoadCredentialEncrypted/SetCredential/etc. by how you set the option, e.g. `passFile.SetCredentialEncrypted = "name:path"`.

> From what I can gather: We're generating a serviceConfig block based on some naming convention that says if there is a string like "a:b` its an encrypted credential and else not? This seems a strange convention to me and idk if it's a useful abstraction. Renaming credentials has nothing to do with encrypted or not encrypted. This seems like a very magic convention to me.

It's not exactly a naming convention, it's the difference between giving `PATH` vs `NAME:PATH`. This part is the legacy behaviour which I've kept from the existing radicle packaging, the bit I've added is what I've described above where you can select a setting key explicitly. Now, as it turns out, Julien who originally added this agrees with you https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2679226342 And radicle is changing upstream soon in a way which would be incompatible with this mechanism, so I think we can just make a breaking change here and do away with this string parsing and checking for colons.

As per https://github.com/NixOS/nixpkgs/pull/475836#issuecomment-3734471720 I will take another crack at this. I think the general approach may sit better with you, and I'll take onboard about making things generally clearer...
