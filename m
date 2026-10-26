From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Mon, 26 Oct 2026 05:41:28 +0000
Message-ID: <547171.rc4374270524@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc4333583945@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc4333583945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4374270524
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets/default.nix b/nixos/modules/security/secrets/default.nix
> @@ -0,0 +1,346 @@
> [...]
> +              - hidden: A hidden text (e.g. password)
> +              - line: A single line of text
> +              - multiline: A multiline text
> +          '';
> +          type = enum [
> +            "hidden"
> +            "line"
> +            "multiline"

openssh private keys are encoded into multiple lines for example. So if you'd want to paste one for whatever reason, it would need that input mode. `clan-core` implements that by having the user paste into a blind (non echoing) terminal, then finish with `Ctrl+D`. The `$EDITOR` should not be used for secrets as it might cache it or heep a history of some sorts.
