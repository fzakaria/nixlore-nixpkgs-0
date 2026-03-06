From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Fri, 06 Mar 2026 22:19:58 +0000
Message-ID: <495303.c4014469608@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4014469608
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, thanks @ibizaman, I think this effort is great, I'm just a bit fearful of working ourselves into a corner we can never get out of again; Breaking changes to contracts will likely not be easily accepted, as they'll always involve changes to every single module that uses them.

> In that light, I see the effort of correctly using LoadCredential as an effort totally worth undertaking but it should be kept orthogonal. Separating the two is IMO a survival necessity otherwise we'll never get there. Of course, one shouldn't hinder the other and it is fair to ask for that.

... which is what I'm worried about. I don't think contracts *need* to be blocked on secrets, and I think rushing improvements to secrets through contracts will hinder improvements there.

Specifically:

> So having the contract doesn't hinder using LoadCredential although it doesn't force one to use it correctly either.

A future initiative to enforce using systemd-creds (or vault, or other services) "correctly" would involve changing the secrets contract. AIUI, it becomes impossible to use `ImportCredential`, which doesn't involve file paths - it loads credentials from the set of system credentials that systemd defines (and may stem from a variety of sources, including things like kernel params).

I think the case of vault exposes that problem a bit better:

> If any, the quantity of services that handle getting secrets from vault is very small in NixOS. So if one uses Vault, they will anyway need to create some adapter to fit how upstream services handle secrets. I don't see how to get away without this.
>
> ...
>
> For better or worse, the current state in NixOS is using a file for the common denominator to share secrets.

Exactly! I think it's possible to design something here, it might be e.g. some kind of adapter that reads metadata from a contract. But if we codify everything as using filepaths today, it will be hard to introduce a solution like that. Worse, existing services that do support vault will not be able to do so at all, since the contract specifies that secrets management must be done through the filesystem.

---

So, again, I completely understand why you're proposing this as-is; It's very pragmatic to just encode what is done in NixOS *today*, and just accept that that's how secrets will be handled in this ecosystem. I'm really worried it'll get us stuck there, though.

That's not to say I don't like the idea, I'm here precisely because I've stumbled upon my own desire for a solution like what vars/selfhostblocks/etc. are proposing, and am finally catching up with the work y'all have been doing. The terminology is great and we need a contract like this for secrets.

---

If I were to counter-propose something today, I'd suggest using simply an attrset that defines a set of secrets without any other metadata, and to document that this makes the secrets available in the systemd credentials store.

Any implementation of the contract could then use systemd's ~~[generator](https://systemd.io/CREDENTIALS/#programming-interface-from-generator-code) concept~~ credentials dir to provide the secrets at runtime; I honestly think agenix/sops-nix should be re-implemented as such anyway, and you've linked to a service that can provide this for vault.

~~Even if they aren't implemented as generators, simply adding the secrets to the systemd credentials store would make everything work.~~ No, misread the doc on generators, those were new to me ^^

Adapting your pseudocode would look like this:

```nix
# Consumer
{ config, ... }: {
  config = {
    secrets.mysecret = { };

    systemd.services.myservice = {
      serviceConfig = {
        DynamicUser = true;
        ImportCredential = [
          config.secrets.mysecret.output # evaluates simply to: "mysecret"
        ];
      };
      environment.MYSECRET = "%d/mysecret";
    };
  };
}
```

Hooking this up to e.g. sops-nix becomes trivial, since we no longer have to worry about file ownerships:

```nix
{
  sops.defaultSopsFile = "/etc/sops/secrets.yaml";
  # Behind the scenes, sops simply grabs `config.secrets.*` that have matching names in
  # `secrets.yaml` and places them in `/run/credstore/`
}
```

But this is probably *too* married to systemd; It is limited as far as user services go, and *some* vault-using services will likely want to be able to access secrets at runtime via an API or something. I also imagine that the anti-systemd crowd would find this solution very unappealing.
