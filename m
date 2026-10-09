From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers of NixOS tests cannot ssh into another container
Date: Fri, 09 Oct 2026 03:32:53 +0000
Message-ID: <571668.c6073718711@nixpkgs.nixlore.dev>
In-Reply-To: <571668@nixpkgs.nixlore.dev>
References: <571668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571668#issuecomment-6073718711
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disabling SSHCONF_CHECKPERM only in NixOS tests seem fine.

Yes, this is what I was proposing, sorry for being unclear.

> I think there are more programs having similar issues and ssh is just one of them.

Yes. There's this similar issue in systemd (it's about permissions, not ownership) that lists software (including openssh) that have these strict ownership/permissions checks: https://github.com/systemd/systemd/issues/29435. (I do wonder if this strict ownership/permission checking is a bit of an antipattern on modern Linux. The systemd folks seem to think so.)

> Fixing the file owner/group is the right thing to me.

Agreed.

> Can we map root inside the container to the same root outside the container and use a non-root user to do things in the container?

That would require a change to how nix sets up the build sandbox: https://github.com/NixOS/nix/blob/81da9300cb4d232e254dff4f366caaceec1d3723/src/libstore/linux/build/linux-derivation-builder.cc#L631-L632. I don't think it's a good idea to do. It would mean that consequences of a sandbox escape would be worse. This is one of the misdesigns with docker: you have to [opt in to the more secure behavior](https://docs.docker.com/engine/security/userns-remap/#about-remapping-and-subordinate-user-and-group-ids):

> The best way to prevent privilege-escalation attacks from within a container is to configure your container's applications to run as unprivileged users.

Fortunately nix doesn't have this behavior: it *always* maps us to the build user on the host (or the current user, which I guess is for daemonless nix?).

I don't know of a better way to get the ownership to line up than hacks like I mentioned above: do something entirely too clever with a tool like bindfs to remap uid and gids ([source](https://stackoverflow.com/a/79393371)). Would love to be informed that I'm wrong, though!
