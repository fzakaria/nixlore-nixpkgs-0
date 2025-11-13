From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 13 Nov 2025 17:35:56 +0000
Message-ID: <460730.c3528945877@nixpkgs.nixlore.dev>
In-Reply-To: <460730@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#issuecomment-3528945877
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are a few points:
1. I guess that the update to 16.0 will happen automatically like #461038, I am just waiting for 1.25.3 to hit unstable so there isn't one more package that is staling the propagation to the final branches.
2. This means this PR will probably drop the package update, and we can just concentrate to merge the smartmon tools. We need a good way of handling this. Like @karlprieb mentioned, this should be optional and shouldn't be forced to everyone. This can mess up with someones schedule to make drives sleep, so we need to be very careful!
3. With that said, systemd monitoring is a bit beyond the scope of this PR then, especially since we do not know what is needed to make it run correctly on NixOS. I would suggest to postpone this to a separate PR where we can tackle it :)

Points 1. and 3. both need `go-1.25.3` (https://nixpk.gs/pr-tracker.html?pr=451802), so lets wait until it hits unstable.

Regarding 2., what would be the main point of this PR (IMHO):
Maybe a custom option `services.beszel-agent.smartmon` would be appropriate with `enable` and `package` options. If there is a better or more elegant way, I am open for suggestions.
