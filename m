From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 22:51:54 +0000
Message-ID: <475836.c3762129417@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#issuecomment-3762129417
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The semantics of importcredential are quite different, it doesn't take a path it just takes a name (or glob, but we don't want that in the common case that we're configuring a single secret.) It then looks up the cred under well-known search paths.
> > Which is fine, but doesn't serve the 99% use-case imo of LoadCredential, where a nixos user just wants to pass a secret from some file under their control, without having to read any systemd docs, or even be aware that systems creds are used under the covers.
> 
> So this is where I think I philosophically disagree. I want loading credentials from known sources (hypervisor, initrd, bootloader, credstore), with well-known, documented ids (like e.g. documented in https://www.freedesktop.org/software/systemd/man/latest/systemd.system-credentials.html) to be the norm; not the exception; as it makes NixOS behave well with hypervisors and other tooling that standardize on the use of systemd credentials. This means that by default we really ought to be using `ImportCredential=` everywhere and `LoadCredential` to a custom path should be a very strong exception and not the norm; and probably something that somebody should write themselves and not something we should magically abstract over.
> 
> I really would prefer we instead just say "Radicale credentials are under the `radicale.*` namespace and they can be passed in in any form: Hypervisor (smbios), arguments to systemd-nspawn, kernel command line, initrd; encrypted credential on the ESP, encrypted credential on the host; unencrypted credential.... `ImportCredentials` checks all these sources in order.
> 
> This makes NixOS a good citizen that integrates with all these goodies out of the box. If we're gonna encourage abstractions that `LoadCredential` things from custom paths; this modularity is broken

OK I see where you're coming from, and I think I mostly agree. I don't think it's fair to say this PR necessarily breaks that modularity however - FWIW I've tried to adapt to some of what you're saying and now the default config produced for non-nullable credentials---including privateKeyFile for radicle in this PR---will be `ImportCredential = "${defaultName}";

And I tried to account for upstream services which define well-known credential names from the start - you can use e.g. `mkCredential { defaultName="upstream.name"; fixedName = true; }`, which allows you to Set, Load, or Import with a rename and enforces the credential is mounted for the service under that fixed name.

So I think this would be enough to say that NixOS behaves well and is a good systemd citizen with this PR? But even so, is your position still that the flexibility of supporting Load/Set is not worth all this complexity? Even if it can be done in a way that plays nicely with the ecosystem and makes conforming with good practices the default & easy thing to do?

I also want to drill a bit more into what your ideal solution looks like in a handful of different scenarios if you don't mind...

1. Say an upstream service defines a well-known credential name for a secret which it knows how to consume. Should we support importing with a rename like `ImportCredential = "name:rename";`?
    - I worry that this is a shared namespace, so otherwise we're relying on upstreams to look for sensible cred names which don't collide.
    - Follow up, if an upstream service *does not* define well-known credential names or have inbuilt handling of credentials. Should *we* define the expected credential names in this situation and just document them? Or ask for configuration of the credential name?

2. Say an upstream service supports an *optional* credential. Should we configure in the module options whether the user intends to supply a credential? Or just set up the `ImportCredential setting` regardless, and let them just provide it or not?

Noting that there are potentially two degrees of freedom here; is the credential enabled & expected, what credential (re)name should used.

If we want to surface both of them for configuration this is two settings with their own defaults, and this makes the representation with module options more complex again. Whereas if we don't want to surface either of them we are in the interesting situation that there's no use for any config options at all relating to the secret, since the service already knows where to look for creds, and can see dynamically whether optional creds are actually supplied. I wonder if this would hurt discoverability.

Anyway thanks for engaging with this so far, excited to be making progress. Excuse my editing of this comment a few times, trying to organize my thoughts a little more clearly and nobody has responded yet.
