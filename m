From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memos: 0.25.3 -> 0.26.2
Date: Sun, 19 Apr 2026 11:11:40 +0000
Message-ID: <510707.r4135838720@nixpkgs.nixlore.dev>
In-Reply-To: <510707@nixpkgs.nixlore.dev>
References: <510707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510707#pullrequestreview-4135838720
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi,

Thanks for catching up about the `openFirewall` thing. Did not catch that before as I already had the port opened for something else.

About the default port not being 8081, this was for two reasons :
1. The users will probably just take the default `docker-compose` values and try to access `http://localhost:5230`, as said in the documentation for docker instead of going through the official docs and seeing that for the binary version, it is 8081 instead. This might not be a good justification for It but hey, I had to make a choice.
2. The port 8081 is mainly used for testing purposes, and many default applications choose this port for pretty much everything (which is dumb IMO), thus not changing the default value may have a port conflict on first startup. Once again, I just made a choice of taking the `docker-compose` port which would have less conflicts in case of deploying Memos to a shared server with other services running on it.

As for the whole environment-variables-envfile thing, I strongly disagree with you. I purposefully chose not to use static Nix values for each and every possible Env value of Memos to be more flexible. Personnaly, I do not want to get back to this NixOS module each and everytime an upstream variable changes, or is added in the future. I get It that It won't be that often, but I hate hardcoding things that remove flexibility. This Is why I had a `settings` value that Is then converted into a key-value env file. I also chose, for flexibility, to allow users to input their own env file. I have an example where not having the option to supply your own is bad : when you have, like me, an entire production infrastructure ran on disposable microVMs on NixOS and have an LVM mount that keeps the configuration file on a separate disk.


As always, I'm open to suggestions but for this kind of big change, I would like to have another POV of someone else. Especially as this PR will break the module for everyone using It.


Cheers
