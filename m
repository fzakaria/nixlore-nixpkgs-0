From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 19 Mar 2026 20:24:36 +0000
Message-ID: <446307.c4093084009@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4093084009
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7 I'm looking at the diff with [the version I'm daily driving](https://github.com/gaelj/nixpkgs/commit/6f2d4351956711ac524a31c77ec104b06889d8c4) and a few things caught my eye:

- `setupConfigDirs` setup script isn't called any more (the line is commented). It was definitely needed, unless you found a proper way to do it?
- the 2 `maybeTouchFile` statements were removed from the install script. These are necessary in a virgin install: an empty file triggers a warning in cscli, whereas no file makes it crash.
- the 2 `maybeInstallConfigFile` statements that have been commented out, IIRC are needed for some `cscli` subcommands to work

So I'll wait for your feedback before giving it an actual try :)
