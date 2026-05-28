From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-initrd-ng: don't error out if a copy source is nonexistent
Date: Thu, 28 May 2026 15:11:43 +0000
Message-ID: <524907.c4565499675@nixpkgs.nixlore.dev>
In-Reply-To: <524907@nixpkgs.nixlore.dev>
References: <524907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524907#issuecomment-4565499675
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experimented with manually setting `config.CONFIG_MODULES = "n"` and that does indeed seem to fix the problem that prompted this PR (and also eliminates several other configuration kludges I had).

I see where you're coming from about wanting `make-initrd-ng` not to ignore things it was explicitly told to copy, just because they don't exist.  You may consider this specific patch withdrawn. I am going to push back a little on this part of what you say, though:

>  In this case, the initrd module should not simply assume that a lack of MODULES information means the kernel has modules; since the information isn't available at eval time, it does just need to pick the assumption it wants to have, but it should also check that the assumption is correct at build time. Frankly, it's already doing this. The build-time error you got that the necessary files don't exist is a build-time check about this.

From my point of view, the `modules-shrunk` derivation being empty _is_ the reliable build-time signal that modules are unavailable in this kernel configuration, that you say NixOS doesn't currently have.  It should not provoke an error; it should be _honored_.  All the configuration that currently happens at eval time based on the unreliable `CONFIG_MODULES=n` check should be _moved_ to build time and made dependent on this signal.  Or better, the kernel derivation should produce an output that's just `include/config/auto.conf` (note: _not_ `.config`), _that_ should be taken as the canonical source of truth for what kernel configuration options are set, and _all_ the eval-time checks of kernel configuration should be moved to build time.

I think this because, having been fighting with Kconfig trying to get my kernel just so, for several weeks now, I'm convinced that eval-time tests of kernel configuration _can never_ be 100% accurate.  The kernel's build scripts are just too happy to change things around on you.

----

Anyway, that's a lot bigger of a project than I can personally tackle.  However:

> We still don't represent CONFIG_FOO=n at all; only =y / =m, so your =n is getting ignored and treated as not existing in the config):

The trouble with how it works now is that Kconfig never writes out `CONFIG_FOO=n`.  When a boolean option is off, you _always_ either get `# CONFIG_FOO is not set`, or `CONFIG_FOO` isn't mentioned at all in the processed config file.

Therefore, `readConfig` is actually correct as is! It should _not_ try to parse out a comprehensive attrset of boolean options that are off, because there is no way to get such a list.  (Think about all the options that turn off entire submenus.)  Instead, it is all the places that do `isSet "FOO" -> isYes "FOO"`, or similar, that are wrong.  An option that is not set should be treated as an option that's _off_, because that's what it means to the kernel itself.

_That_, I would be willing to work up a patch for, but I'd like to hear confirmation that such a patch would be accepted before I put any time into it.
