From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Sun, 23 Aug 2026 11:27:35 +0000
Message-ID: <487367.c5385753771@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5385753771
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need an IdP? I've been running the netbird-relay fine (via podman) using using the NB_AUTH_SECRET. It doesn't seem to require an IdP.

It's not about `netbird-relay`, It's just much more convenient to have the embedded IdP when you run netbird fully managed with NixOS. Else you need to also configure another external IdP software.

Overall in the end I'd like to be as near to the official way NetBird does things now by default (embedded IdP, netbird-relay instead of coturn, allow Traefik for the `netbird-proxy`), by still allowing the other (legacy) options that NetBird offers.

Unfortunately I didn't have time to get anything ready for a PR. Still I want to provide a little sneak peek what I'm currently using to sucessfully run 2 NixOS 26.05 hosts to run netbird (one with the reverse proxy feature): https://github.com/RafaelKr/nixpkgs/commits/wip/nixos-26.05-netbird

The first 5 commits are just some fixes on top of this PR (some could already be applied to master, independently of this PR). Then comes an interesting commit, opening up the possibility for different ingress reverse proxies, still only providing nginx at that point. Later there is [nixos/netbird: add Traefik ingress backend](https://github.com/RafaelKr/nixpkgs/commit/efc289150e0a23a28639e1dda966e7869871bcc2) and then on top of that the reverse proxy component is introduced.

Please don't go into much detail yet, but it's more or less how the final configuration shape may look.
