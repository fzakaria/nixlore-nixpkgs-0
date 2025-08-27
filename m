From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Wed, 27 Aug 2025 15:14:08 +0000
Message-ID: <436857.c3228624322@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#issuecomment-3228624322
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not quite sure how it preserves backwards compat, haha. Let's take an example where a user has configured their Nginx to point to `/run/anubis/anubis-my-instance.sock`. This line in the PR changes it to `/run/anubis/anubis-my-instance/anubis-my-instance.sock`: https://github.com/NixOS/nixpkgs/pull/436857/files#diff-c76c11e72daf9319e6bb9ea02181875ba039cc57371330a131fe3ccd867f36a8L185

Sorry, I wasn't clear enough.  
My suggestion was to only change how `RuntimeDirectory` is computed and forget about the rest. The default values don't have to be changed, as long as we're able to correctly infer their runtime directory.  
It won't fix configurations having two instances with `BIND=/run/anubis/instance-1.sock` and `BIND=/run/anubis/instance-2.sock`. But this setup is broken: these configurations must be migrated to use distinct runtime directories anyway.
The good thing imo is that it preserves the current behavior with a single instance and default `BIND`.

In addition to this proposal, the description of `BIND` and `METRICS_BIND` could be updated to let know the users they have to use distinct runtime directories.

Edit: here's a tentative https://github.com/NixOS/nixpkgs/pull/437667. Please let me know what you think about it.
