From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/misc/locate: Support running updatedb as user nobody
Date: Mon, 24 Aug 2026 03:24:10 +0000
Message-ID: <555749.c5390342297@nixpkgs.nixlore.dev>
In-Reply-To: <555749@nixpkgs.nixlore.dev>
References: <555749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555749#issuecomment-5390342297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nobody should be using the nobody user, so it definitely should be a separate service user.

> even though it was only applied when using findutils locate. Now the option is gone entirely 

Because I removed support for findutils entirely as it was the most basic option of all implementations, only supported a fraction of the options in the module, it was broken for I think close to 6 months and no one noticed, and I wanted to reduce the maintenance overhead of the module.

> with the intention to run updatedb as user nobody with restricted access

It is already running with hardening options and the entire disk is read only for the process except for /var/cache where the db is written. There is an option to exclude certain paths which I would recommend using before going down this route.

> I would like to have more fine-grained control over which user can find which files, and thus the option to run updatedb as a non-root user with restricted access.

Sure, but this is a feature request, not a bug. Neither mlocate nor plocate did ever support this option. I am not planning on working on anything in that direction and I must say I am not really keen on such an option. People will set it and then the majority of files in their find DB will be missing. 

> In Home Manager, I have set:

I am not really interested in cross repo things with home-manager. So for the sake of keeping the scope small lets talk about systemd user units which NixOS natively supports.
