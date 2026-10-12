From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 12 Oct 2026 20:55:39 +0000
Message-ID: <552103.c6132456505@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-6132456505
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I spent _several more hours_ converting my config options to the new format, with a lot of RTFMing, thinking I'd be able to proceed with the migration thereafter. Nuh uh. I finally got done and wanted to build/check the config first just to be sure and I just keep getting these eval errors, even when evaluating/building another config which should NOT be checking the stalwart options (they SHOULD be gatekept by a `lib.mkIf <condition that evals to false>`)...
> attribute xyz missing
>
> My guess is that `services.stalwart.provision.objects.<name>.objects`'s type `lib.types.attrsOf lib.types.attrs` is making it so the expression is evaluated eagerly when imported? And thus other values which are gatekept succesfully by the `lib.mkIf`, in this case the sops secret or the custom option I defined `homelab.proxy.targets`, come up as missing? I don't know all that much about the nixpkgs lib types but I do know I'm able to use references to `config` in many, many other nixos modules... I'd really appreciate being able to reference other values and not have to hardcode some things in the provision.objects section. Fixed that problem by redefining all the options with this instead, not sure if it's the cleanest approach though:
>
> ```diff
>                objects = lib.mkOption {
> -                type = lib.types.attrsOf lib.types.attrs;
> +                type = lib.types.lazyAttrsOf lib.types.attrs;
>                  description = "The objects in the set. Attribute names define IDs that can be referenced with `#name` elsewhere where an ID is expected.";
>                };
> ```
interesting, i did not know about this until now! i'll fix this up

> Then I hit this problem:
> attribute 'bind' missing
>
> Which was due to the example listener config for manageSieve I blindly copied over from the aforementioned [stalwart.md](https://github.com/NixOS/nixpkgs/blob/3c28927584e70c6d2b2e08f2acb7e97099680082/nixos/modules/services/mail/stalwart/stalwart.md), the option `local-port` does not exist; `bind` is expected:

> So you might wanna update that example, as well as the example within the module options' example which use an attrset of bool values which is also incorrect:

good catches! these were remnants and mistranslations of my old config :sweat_smile:

> Also, I might as well ask since I'm here: Seeing as the `bind` option was using an attrset of bool values and now uses a simple list, can the same be said of any configuration option that uses a Set?

yup! it didn't used to translate this, but I realized there was no reason not to, and we had rich type info already, so I implemented it

> Oh well. I just love answering my own questions don't I? Maybe I just wish the set -> list conversion was explained on the wiki or something.

that can be fixed!

> Sleep it is.
>
> Will update on how the migration went soonish.

godspeed :saluting_face:
