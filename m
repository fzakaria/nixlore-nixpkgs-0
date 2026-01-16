From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 20:29:47 +0000
Message-ID: <475836.c3761706231@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#issuecomment-3761706231
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The semantics of importcredential are quite different, it doesn't take a path it just takes a name (or glob, but we don't want that in the common case that we're configuring a single secret.) It then looks up the cred under well-known search paths.
> Which is fine, but doesn't serve the 99% use-case imo of LoadCredential, where a nixos user just wants to pass a secret from some file under their control, without having to read any systemd docs, or even be aware that systems creds are used under the covers.

So this is where I think I philosophically disagree.  I want loading credentials from known sources  (hypervisor, initrd, bootloader, credstore), with well-known, documented ids (like e.g. documented in https://www.freedesktop.org/software/systemd/man/latest/systemd.system-credentials.html) to be the norm; not the exception; as it makes NixOS behave well with hypervisors and other tooling that standardize on the use of systemd credentials.  This means that by default we really ought to be using `ImportCredential=` everywhere and `LoadCredential` to a custom path should be a very strong exception and not the norm; and probably something that somebody should write themselves and not something we should magically abstract over.

I really would prefer we instead just say  "Radicale credentials are under the  `radicale.*` namespace and they can be passed in in any form:   Hypervisor (smbios),  arguments to systemd-nspawn,   kernel command line, initrd; encrypted credential on the ESP, encrypted credential on the host; unencrypted credential.... `ImportCredentials` checks all these sources in order.

This makes NixOS a good citizen that integrates with all these goodies out of the box. If we're gonna encourage abstractions that `LoadCredential` things from custom paths; this modularity is broken
