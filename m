From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Sat, 06 Jun 2026 06:16:14 +0000
Message-ID: <441904.c4637645536@nixpkgs.nixlore.dev>
In-Reply-To: <441904@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#issuecomment-4637645536
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently the wrapper script sets the browser environment variable to `lib.getExe google-chrome`, which _is_ what the upstream project does. Though in Nixpkgs this is an issue, as `browsertrix-crawler` is open-source (AGPLv3), while `google-chrome` is unfree. One option is to just not set the `BROWSER_*` environment variables in the wrapper script.

This will just make it so people have to add allow unfree in their configs it looks like it would be viable and the way to go removing the chrome dependent items from what I am seeing it indeed does not have to be chrome

> I don't think `nix-update` can handle the updating of the `replayweb.page` dependency. If the updating proves to be too much of a hastle, I can write my own `update.sh` script.

https://github.com/NixOS/nixpkgs/blob/c0fa46524166c49d444c94812e05aff7188bafe7/pkgs/by-name/go/google-chrome/update.sh

I looked at what others have done and indeed they use a shell script to negate the bad handling so that would likely be the way to go for here as well
