From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Mon, 21 Jul 2025 21:46:10 +0000
Message-ID: <426828.c3099306677@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3099306677
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pardon, it might be outside of scope but is `fromKDL` a goal too? I would (metaphorically) kill to not be locked into only JSON (or worse, TOML).

As in, using the KDL-in-Nix DSL defined here (with "documents", "splats", "nodes", etc) and returning a JSON-shaped configuration?

Something like this is potentially worth doing in the future if we want to support arbitrary KDL queries (with KQL) or validation of "KDL schema"; but it's certainly not in scope for this PR. I also don't quite get *why* you'd want to do this. In the context of Nix configuration in `evalModules`, the KDL configuration is just strictly less flexible than the existing module system, for like, no benefit.

If you mean, like [JSON-in-KDL](https://github.com/kdl-org/kdl/blob/main/JSON-IN-KDL.md)(-in-Nix), then yes you can totally do that with this PR. just plug the output of `kdl.generator` into another derivation that converts "JSON-in-KDL" to JSON. but Why would you do that?
