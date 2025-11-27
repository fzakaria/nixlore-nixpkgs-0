From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/autossh: replace with plain systemd ssh service
Date: Thu, 27 Nov 2025 08:51:21 +0000
Message-ID: <462550.c3584786705@nixpkgs.nixlore.dev>
In-Reply-To: <462550@nixpkgs.nixlore.dev>
References: <462550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462550#issuecomment-3584786705
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you should know what you are doing before making such a change. I am not saying that you don't, but I can imagine there is a lot of special cases.
> 
> If you are omniscient

I hate to disappoint you, but... nope ;).

> you tested this for literally months with 5 different users

I use this just for myself, I have no 5 other users who need this. 

> I would give you a 🥇. So, conceptually a _great_ move. Whether it won't backfire somehow, is anyone's guess at this point.

Sure, any change is a risk. The current setup is not perfect either - aside from being abandoned, for example when systemd sends the services a SIGTERM to close down gracefully, it actually exits with an error, making systemd infer that the service failed.

So failing omniscience and 5 different users, perhaps the following strategy would work:

* Introduce the replacement service without removing the current one (perhaps it should be called "autossh-ng"? :) )
* Add a note to the release notes and autossh module docs inviting users to use the new service instead
* Wait for bug reports, fix any bugs
* If no new bugs have appeared for a year or so, deprecated the current autossh module.

I'm not necessarily planning on doing this myself, I opened this issue just to record the fact that this might be a valuable thing for someone to do at some point, and get feedback on it ;)
