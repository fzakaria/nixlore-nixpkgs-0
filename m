From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Fri, 31 Jul 2026 15:18:49 +0000
Message-ID: <541149.r4829806615@nixpkgs.nixlore.dev>
In-Reply-To: <541149@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#pullrequestreview-4829806615
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Although I am unfamiliar with the `/nixos/modules/services/networking/jigasi.nix` security requirements, expanding secrets in CLI arguments leaks local credentials. Whether this should be ignored depends on the use case.
>
> Yes, I agree, and I have previously attached a screenshot that shows how `token` will show up in plain text when doing `sudo systemctl status syncthing-relay.service`. However, if you follow the rest of the comments, I have mentioned that the syncthing-relay codebase has **no** other method to pass or provide this value other than through a CLI flag, and I have also linked exactly where in the syncthing-relay Go codebase this value is parsed.
>
> I have also mentioned that for a client to connect to a private relay, they need to hardcode the token, in plain text, in the relay connection URI. It's for this reason I concluded that turning this token into a proper secret that integrates nicely with NixOS and doesn't leak to the store or in the Systemd logs would require extensive changes to the Syncthing codebase, which is a huge undertaking that I simply do not have the time for right now.
>
> If anyone more knowledgeable on Nix or Systemd has an idea of how to secure this value without committing to a lengthy period of learning Syncthing's codebase and making PRs to turn the token into a proper secret, I am willing to try it.

Considering Syncthing already locally leaks the secret, resolving the local CLI argument leak seems out of the scope of this PR. The current approach seems fine to me.

This PR LGTM, except for [resolving the potentially wrong `{option}` use](https://github.com/NixOS/nixpkgs/pull/541149#discussion_r3691404106). I would prefer for someone with more Nixpkgs review experience to approve or reject the [`maintainers` enforcement](https://github.com/NixOS/nixpkgs/pull/541149#discussion_r3666927453). I have not tested this PR.
