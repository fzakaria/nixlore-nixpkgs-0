From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] edmarketconnector: add addonLibs
Date: Sat, 04 Apr 2026 21:22:21 +0000
Message-ID: <497541.c4187768853@nixpkgs.nixlore.dev>
In-Reply-To: <497541@nixpkgs.nixlore.dev>
References: <497541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497541#issuecomment-4187768853
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so the TLDR is that its technically possible to package the plugins, but that would require a package for each, a NixOS Module to enable this program and then add plugin packages you want, which then adds more complexity all around, and the plugins might change any time and i would be stuck maintaining them all, including the patches i have to make to EDMC to make it work with the nix packages in the first place. So instead, i will edit the package here to include dependencies for all the plugin browser plugins, since those are installable via the program packaged here. So thats certainly in scope. And then i will add an overwritable empty list that gets added to this stuff for "extraPluginDependencies" or something like that. 

That way all the most common plugins will work, if someone wants another plugin they have a fairly easy time adding the dependencies needed. And if i ever feel like a true nix native solution would be doable and nice to have, i can still do that instead later.
