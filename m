From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firezone-server: 0-unstable-2025-03-15 -> 0-unstable-2025-08-31
Date: Fri, 05 Sep 2025 15:55:41 +0000
Message-ID: <433162.rc2325467830@nixpkgs.nixlore.dev>
In-Reply-To: <433162.patch.a536b2a1d666@nixpkgs.nixlore.dev>
References: <433162@nixpkgs.nixlore.dev> <433162.patch.a536b2a1d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433162#discussion_r2325467830
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firezone/firezone.nix b/nixos/tests/firezone/firezone.nix
> @@ -62,14 +94,22 @@ in
> [...]
>                  client = {
>                    type = "service_account";
>                    name = "A client";
>                    email = "client@example.com";
>                  };
>                };
> +              # service accounts aren't members of 'Everyone' so we need to add a separate group
> +              groups.main = {

Can we add a release note detailing this? I know that this change is from Firezone itself and not directly related to the module, but it definitely is an unexpected change that will require users to add their own groups. I see that there's no good way to add a warning to the module since there is no related change here, so I think it's probably best to add a short release note entry to inform users of this, maybe something like:

```
Firezone's Everybody group doesn't include service accounts anymore. If you have previously used this group to add authorizations for service accounts, you will have to create a group manually.
```
