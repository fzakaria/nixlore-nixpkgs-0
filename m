From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: add support for hashed passwords
Date: Sun, 14 Jun 2026 19:52:29 +0000
Message-ID: <531729.rc3410137151@nixpkgs.nixlore.dev>
In-Reply-To: <531729.patch.fe8528d53376@nixpkgs.nixlore.dev>
References: <531729@nixpkgs.nixlore.dev> <531729.patch.fe8528d53376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531729#discussion_r3410137151
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -69,6 +69,17 @@ in
> [...]
> +    hashedPasswords = mkOption {
> +      default = if (lib.versionAtLeast config.system.stateVersion "26.11") then true else false;
> +      type = types.bool;
> +      description = ''
> +        If this option is set, all passwords specified in {option}`services.anki-sync-server.users.*.password` and {option}`services.anki-sync-server.users.*.passwordFile` need to be specified as pbkdf2-sha256 hashes instead.
> +        Mixing hashed and plaintext passwords is not supported by anki.
> +
> +        The pbkdf2-sha256 hashes need to specified like this: `$pbkdf2-sha256$i=600000,l=32$g6qx1Io6LBOBCPaddQZGrw$nTbHvImoONfL+Ju4n2IIg0Lw+pWQvrmiGTMyE/XNejk` and can be generated using the {package}`pbkdf2-password-hash` package.

`{package}` is used in generated option docs and breaks the NixOS manual build. I reproduced `manual-nixos`; it fails rendering `services.anki-sync-server.hashedPasswords` with `md token not supported ... meta={'name': 'package'}`. Use plain backticks or avoid the `{package}` role there.

AI-assisted disclosure: these review notes were prepared with Codex (GPT-5) and posted at the request of the reviewer, in line with the Nixpkgs Automation/AI policy.
