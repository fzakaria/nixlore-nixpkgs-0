From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Sun, 15 Mar 2026 14:06:59 +0000
Message-ID: <498543.rc2936784079@nixpkgs.nixlore.dev>
In-Reply-To: <498543.rc2935370564@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev> <498543.rc2935370564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#discussion_r2936784079
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -199,9 +214,19 @@ in
> [...]
> +          Settings with the same structure used in radicle's `config.json`.
> +
> +          Fro the overall configuration options, see <https://docs.rs/radicle/${crate-version}/radicle/profile/config/struct.Config.html>.
> +          For the "node" section, see <https://docs.rs/radicle/${crate-version}/radicle/node/config/struct.Config.html>.
> +          For the "web" section, see <https://docs.rs/radicle/${crate-version}/radicle/web/struct.Config.html>.
> +          For the "cli" section, see <https://docs.rs/radicle/${crate-version}/radicle/cli/struct.Config.html>.
> +
> +          Please note that setting names are *snake_case* in the rust documentaiton above, while the `config.json` requires *camelCase*.

> I do not think that referring to the source here is a good idea.

I agree in general, and also IIUC nixpkgs generally doesn't document the various config files or point users to such documentation.

For radicle however there seem to be no documentation (no _viably friendly_ documentation: most people will just say "nope - not for me" if presented with a command that prints a json schema) so putting in some extra effort might be worth it?

Of course, the ideal solution here would be if radicle published some documentation we could just refer users to... any chance we could get them to publish human-readable documentation generated from the json schema?

For example, this is what I generated with the `generate-schema-doc` command from [json-schema-for-humans](https://search.nixos.org/packages?channel=unstable&query=json-schema-for-humans): [schema_doc.zip](https://github.com/user-attachments/files/26004709/schema_doc.zip).
