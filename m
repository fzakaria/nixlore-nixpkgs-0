From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-aitum-stream-suite: init at 1.2.6
Date: Mon, 30 Nov 2026 02:24:29 +0000
Message-ID: <591999.r6106193680@nixpkgs.nixlore.dev>
In-Reply-To: <591999@nixpkgs.nixlore.dev>
References: <591999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591999#pullrequestreview-6106193680
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My main concern is the removal of the two plugins. They just received updates, so they are still maintained and probably have users:

- Aitum/obs-aitum-multistream released 1.0.10 on 2026-11-26
- Aitum/obs-vertical-canvas released 1.6.8 on 2026-11-18

Neither repo is archived, and neither README mentions Stream Suite or a deprecation. I'd keep them around for now and init the new plugin, so users can move to it smoothly.

This PR also does the removal in the init commit, it should be a separate commit. Aliases are possible for this set: `plugins.nix` can append `// lib.optionalAttrs config.allowAliases { … }` with throws, like `pkgs/servers/sql/postgresql/ext.nix` and `pkgs/by-name/mp/mpv/scripts.nix` do.

Lastly, the new package is created from `obs-vertical-canvas.nix` and its maintainers are carried over to it. I'd ask them first.

Adding this plugin as a new package, with yourself as maintainer, should be fine. Later we can properly remove those two.
