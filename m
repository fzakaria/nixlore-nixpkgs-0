From: "Vagahbond" <Vagahbond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.ente Configure virtual host for albums instead of alias
Date: Mon, 17 Aug 2026 22:26:51 +0000
Message-ID: <545460.c5320983892@nixpkgs.nixlore.dev>
In-Reply-To: <545460@nixpkgs.nixlore.dev>
References: <545460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545460#issuecomment-5320983892
X-GitHub-Login: Vagahbond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have not tried and do not know where to find the "join album" button, however sharing was broken and now works on phone, Mac, and web for me
> > If you can tell me how to replicate the join album problem, I can try?
> 
> I think it happens when someone is explicitly invited to an album via a link? I just found it while grepping for `ente.com` strings in the ente-web package output, not by testing it on a live instance. This definitely needs to be replaced though since the builder clearly sends sensitive data (the jwt token) in the query params and it would not be good if it was sent to ente.com.
> 
> Just checked when they added that and it seems to be [a change from 3 months ago](https://github.com/ente/ente/commit/7013b4193d55c6fdca4874d0634817047bfdbce1), so definitely after I had originally added those URLs. Basically the fix is just to add `"https://photos.ente.com"` as a pattern here (which seems to be the new url for the old `web.ente.io`)
> 
> https://github.com/NixOS/nixpkgs/blob/fe6deff5fad4a42d0e08d2bab3f2d6c7c88f3fe5/pkgs/by-name/en/ente-web/package.nix#L87

I tried on my instance inviting to join an album with a link and everything did lead to my instance and not actual `ente`. 
However I also understand your point, thank you for pointing to precise commits
