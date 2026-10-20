From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:47:44 +0000
Message-ID: <574069.r5587070570@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#pullrequestreview-5587070570
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tackling this as well!

Couple things that didn't fit anywhere else:
- [ ] this should not go into `networking`, but into `web-apps`.
- [ ] `meta.maintainers`/`meta.doc` are missing
- [ ] probably should have some tests, if possible
- [ ] a release note entry is required for new modules
- [ ] PR/commit tile should be `nixos/fluxer: init module`
- [ ] add `package = mkPackageOption ...` options

On a different note, if I counted correctly, this currently needs 17 secrets to be configured. That's... a lot. I know this is fluxer's "fault", but maybe we could do something similar to the fluxer upstream, and the mastodon module in nixpkgs, which default-generates missing secret files on first startup. I'd still definitely want to keep a way to manually configure these, but a default would be nice (plus you can then collect the generated secrets into proper secret files)
