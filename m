From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Mon, 26 Oct 2026 06:02:33 +0000
Message-ID: <547171.c6409366324@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-6409366324
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the plan is for me and lassulus to switch our machines to it before merging

That's a good start but a larger user base would be much better.

> Even when merged [...] it would be an opt-in thingy for people who want to try it out

Nix flakes feature was added with that same idea in mind. It became hard to change very quickly, despite its experimental status. Statuses don't mean anything. Exposure is what locks you in. Merging this into nixpkgs is the wrong kind of exposure for the state the project is in, I believe, and probably still will be after being tested by just 2 people IMO.

> "secret sharing" is meant to be handled by the backend, I think?

I don't see how this solves the issue I was describing. You still need means of declaring something as `shared` in the nix interface.  For example, you might have all your machines have the same root password or distinct ones. In both cases you'd want to simply have a module to import into all machines. Therefore `shared` must be an eval time feature and that's where the root of the problem lies. Whenever you change something that is `shared` there are potential side effects on other files of other machines that you cannot `see` or `plan` without evaluating all of them.

I'm almost certain that you will encounter some unforeseen problems once you actually implement this. One more reason to have a fully working backend and a separate repo to iterate on.

> The conclusion we have reached is indeed that backends should preferably just not allow the configuration to read the public files

nice :+1:
