From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 17:51:09 +0000
Message-ID: <485453.r3754220205@nixpkgs.nixlore.dev>
In-Reply-To: <485453@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#pullrequestreview-3754220205
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work on this. I would really like a standard pattern for configuring secrets in NixOS!

My initial reaction was that it would make sense to use the module system more. I hacked up a quick demo then. Then today read the RFC again (last time was a long time ago). I realized independently landed on almost exactly the same thing as [modules-interface](https://github.com/fricklerhandwerk/module-interfaces)! I've now also read the previous PR which seems closer to that.  
I think doing that way has nice benefits because the module system takes care of some things for you, like propagating `_file` so errors point to the right place. It also seems more idiomatic to parametrize modules via `config._module.args` & `config` directly instead of using functors.
Basically my gut feeling is "I like the other version better". I'm not saying that as opposition to this implementation, just think multiple people landing on the same design is a good sign it. I might play with it more to get an idea of the issues you raise for myself.

Anyways, with this implementation, I think it's still possible to use modules in a more idiomatic way and left comments about that.  
I also have opinions about the secrets contract. In general I think it makes sense to have the contracts promise the least possible, so providers have more flexibility in how they're implemented.

Are these APIs going to be frozen as soon as this PR is merged?
If not it could be nice to add a warning when accessing them to say they're still experimental.

Also high level, since contracts are for NixOS behavior, maye only the generic code should be in `lib`, and the contracts themselves all be defined in NixOS modules?
