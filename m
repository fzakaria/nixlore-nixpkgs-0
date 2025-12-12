From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimevr: 0.17.0 -> 18.1.0
Date: Fri, 12 Dec 2025 19:58:37 +0000
Message-ID: <470100.c3647950634@nixpkgs.nixlore.dev>
In-Reply-To: <470100@nixpkgs.nixlore.dev>
References: <470100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470100#issuecomment-3647950634
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stupid question. But we could make our release pipelines trigger the update in here? i like the ideas of the release to be out as soon as we release them. But maybe it is not good practice for nixpkgs? How long does the bot usually take to make a pr?

Packages get added to the queue based on stuff like new releases on GitHub or Repology so in a way your release pipeline does trigger the update; it just has to make it through the queue. I don't know the stats, but I think that only usually takes a few days at most. The problem is when running the update script fails. It isn't uncommon for stuff like a web request to time out due to throttling. You can see the logs for `slimevr` update attempts here: https://nixpkgs-update-logs.nix-community.org/slimevr/

You could have your pipelines auto create a PR using the update script here, but it will have to get reviewed and have a committer merge it.
Note that it also takes a few days for a package update to make it from the `master` branch once merged to `nixpkgs-unstable`. A backporting PR is also needed if you want to keep the stable branch up to date. The backporting PR can be auto-created with the `backport-release-*` GitHub tags and self-merged with the merge bot.
