From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Mon, 09 Nov 2026 09:14:13 +0000
Message-ID: <568938.rc4511108323@nixpkgs.nixlore.dev>
In-Reply-To: <568938.rc4510583859@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.rc4510583859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4511108323
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/liberaforms/default.nix b/nixos/tests/liberaforms/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  name = "liberaforms";
> +  meta.maintainers = lib.teams.ngi.members;
> +
> +  nodes = {
> +    machine =
> +      { pkgs, ... }:
> +      {
> +        imports = [ ./example.nix ];

> I don't think it's that necessary, one more file for nix to parse. I'd understand if it was more than one example then it makes sense to split up.

What you say may be valid and we'd have to actually benchmark it to say for certain, but I think the impact will be quite negligible. This said, this explicit distinction between what's necessary to set up the service and what's only needed for the test makes me like this even further. For example:

```nix
{
  imports = [ ./example.nix ];

  # WARN: Don't use this module in production as it will copy the secret
  # to the world-readable Nix store.
  environment.etc."liberaforms-secret".text = "a_secret_key";
}
```

As a user, I would appreciate this greatly because I'd know what to copy in my config (`example.nix`) and what to do imperatively (write secrets to a file on my system).
