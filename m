From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Tue, 22 Jul 2025 16:13:28 +0000
Message-ID: <426828.c3103619678@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3103619678
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, apologies for not having checked this earlier! I'm currently jet lagged and haven't had the capacity to review this fully. However, I feel it's really important that we get the namespacing right, for a few reasons:

> KDL documents are not as easily consumable in this way: list accessing in Nix is awkward, and whether order matters or how an option is structured, is very application dependent.

This is why I've been stressing that `pkgs.formats` isn't the right place for KDL functions. The goal of [`pkgs.formats`](https://nixos.org/manual/nixos/stable/#sec-settings-options), and [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-1) by extension, is to encode purely structural languages like JSON and TOML. [You said yourself](https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3085258664):

> The KDL format is really more like extraConfig with types.lines than any "settings" shaped format. We should likewise always use the config terminology to refer to KDL-shaped configuration options.

But the entire point of `pkgs.formats` is to encode languages that AREN'T like `extraConfig` - languages that are easily mergeable, and have a singular code representation. KDL isn't one of these.

> i would argue (convergence in) the settings name discussion should not have to be in scope for the purpose of this PR

I understand where you're coming from on this, but I believe it's absolutely in scope. It's difficult to get anything standardized under nixpkgs, mainly because we have to get so many people to agree with it. RFC42 is one of the few standards we have that keeps modules somewhat consistent. Diverging from this format would break a well-established design pattern, and be a big problem for subsequent PRs, as the namespace would no longer have any meaning.
