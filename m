From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Tue, 26 Aug 2025 01:08:58 +0000
Message-ID: <436857.c3222210585@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#issuecomment-3222210585
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that makes sense!

I don't really know what I was thinking with my review but I realized that there's a couple other options you can do here that I think would be better:

The first option is to just add my modified `instanceName` as another function (`runName` or something) and then just use that to get the extra directory: `/run/anubis/${runName name}/${instanceName name}.sock` which would end up being your original intention: `/run/anubis/myname/anubis-myname.sock` and `/run/anubis/default/anubis.sock`.

The second option would be changing the RuntimeDirectory for each instance to be their own folder, i.e. `/run/${instanceName name}/${instanceName name}.sock`, `/run/anubis-myname/anubis-myname.sock`, and `/run/anubis/anubis.sock`.

I'm not entirely sure which would be "best" but personally I think I'm leaning towards the second option? The first option is closer to upstream's method however. Both of these should avoid changing the service name, and address the issue.
