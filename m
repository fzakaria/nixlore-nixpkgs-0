From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Thu, 02 Oct 2025 20:46:25 +0000
Message-ID: <447514.c3362954719@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3362954719
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you considered something that's not hosted in the NixOS repo to solve it? For instance, consider if there's a @tweagbot that's in the maintainers, who when requested for review, unassigns themselves and assigns someone inside Tweag?

We have indeed considered something similar as our first solution. As I've mentioned previously, re-implementing even the simple round-robin assignments can be quite fragile as it requires either keeping internal state (which results in two sources of truth) or making a lot of issue search API requests (`number of maintainers` × `number of repositories under consideration`, I think), both of which feel dirty to just reimplement something that GitHub already does natively. Maybe I'm wrong and there is a simple way to implement this that doesn't run into rate limits; I might investigate this later.

What would be nice is if GitHub allowed to add external teams as collaborators on a project, with no rights other than getting review requests. But alas it doesn't.

I can sympathize with your point of view of not wanting commercial interests have teams under NixOS org. We will discuss this internally and try to think of a better proposal.
