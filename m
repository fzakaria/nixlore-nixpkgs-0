From: "eightballocto" <eightballocto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-printers: service fails during boot when host machine relies on wireless connectivity
Date: Mon, 12 Jan 2026 20:35:13 +0000
Message-ID: <478174.c3740386746@nixpkgs.nixlore.dev>
In-Reply-To: <478174@nixpkgs.nixlore.dev>
References: <478174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478174#issuecomment-3740386746
X-GitHub-Login: eightballocto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > circumvents the entire concept of declarative configuration,
> 
> No, what you're probably missing is the fact the informations you put into `ensurePrinters` are not enough to configure the printer, so it may be declarative but not reproducible. This is why I don't think adding the network-online.target dependency is a solution.

Go figure that I misunderstand basic things and cannot read. I sincerely apologize, I'm still learning.

> The network is required because what CUPS does is to connect to the printer, query its properties via IPP and write a ppd file, without that file you can't print to it.
> 
> I think we could automate this with some script, so you don't need to manually add the printer beforehand, but you need to at least connect to the printer once, in order to run the script and generate the configuration.

That sounds like the most sensible option here, but I'm still confused as to why you think that the aforementioned solution (`network-online.target`) isn't a viable solution.
