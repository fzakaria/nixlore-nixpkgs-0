From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exclude `networking.stevenblack` hosts from auto-complete
Date: Mon, 02 Nov 2026 12:23:38 +0000
Message-ID: <581759.c6577041065@nixpkgs.nixlore.dev>
In-Reply-To: <581759@nixpkgs.nixlore.dev>
References: <581759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581759#issuecomment-6577041065
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. +1 on this being an issue, but there are also some other ways to solve this. One option might be to run a local DNS resolver instead of having them in `/etc/hosts`.

Wouldn't that require a big change to how `networking.stevenblack` is implemented? Also, what if someone is already running a local DNS resolver? Chaining them probably isn't ideal.

> Another would be to overwrite the autocomplete values for hosts entries (e.g. using `zstyle`).

Implemented in the POC above.

> Example on messing with the autocomplete entries: zstyle ':completion:*' hosts ''. Completely kills all hosts autocomplete. Definitely too strong but the idea here is that you could maybe fine tune it with things like ~/.config/ssh/known_hosts only instead of /etc/hosts.

The hosts auto-complete is not only used for `ssh`, but for basically anything to do with hosts, like `ping`. So doing this with `known_hosts` would not solve the issue.
