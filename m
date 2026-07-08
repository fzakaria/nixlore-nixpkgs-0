From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Wed, 08 Jul 2026 10:51:18 +0000
Message-ID: <534884.r4653241135@nixpkgs.nixlore.dev>
In-Reply-To: <534884@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#pullrequestreview-4653241135
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Two minor changes, one of which is entirely a code style nit, then I think this is good to merge.

In particular, I've checked

* GitHub have indeed completely changed their packaging structure, and I also can't see any good way to get the "universal" package we previously used to work.
* The `copilot` command from this package works, including the extensions which motivated the previous move to the "universal" package.
* The new update script works to update again from 1.0.65 to the latest 1.0.69 using `nix-update --commit -u github-copilot-cli`.
* The 1.0.69 `copilot` also works as before.
* The update script works with `--pure` added to the `nix-shell` shebang and `-k` added to the `curl` calls.  Or, rather, it doesn't, but I've noted the changes required to fix that.[^1]

[^1]: we definitely don't want to run in that state normally, as it bypasses the certificate verification, and making certificate verification work in a pure nix shell isn't worth the effort. It was useful to verify the list of packages required for the script.
