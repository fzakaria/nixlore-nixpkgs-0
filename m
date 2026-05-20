From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: only link initrd when enabled
Date: Wed, 20 May 2026 00:18:37 +0000
Message-ID: <517546.c4493327765@nixpkgs.nixlore.dev>
In-Reply-To: <517546@nixpkgs.nixlore.dev>
References: <517546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517546#issuecomment-4493327765
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure there needs to be much more semantics than: if a specific value for an initrd is set, copy it, always.

So I'm thinking broadly:

 - Move the `initrdPath` value out of the `let ... in` bind as its own option.
 - The value can be set by any builder that sets the initrd.
 - The in-tree builders set that option, naturally enabling it.
 - Copying the initrd can then happen when the value is set, wherever the value comes from.

Unless I'm missing something...


... though with that said, I'm not thinking about the `config.system.build.initialRamdisk`/`initrdFile` options, and *those* are basically the main issue: it's what I described as a poorly defined interface.

For consumers of that interface, as long as the option defining the `initrdPath` configures it, it should be fine. But anyone *setting* those values might be in for a breakage.

I don't know what the state of the `systemd.build` bag of values is, with regard to making the values well-defined. Maybe it makes sense to make those the interface for the initrd file, rather than a new option. Otherwise, whatever is done *probably* should ensure that they are properly warning for deprecation/erroring with instruction to use the new interface.
