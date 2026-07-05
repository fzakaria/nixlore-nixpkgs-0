From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Sun, 05 Jul 2026 17:24:07 +0000
Message-ID: <533961.c4886932690@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#issuecomment-4886932690
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Then please do it :) Let's wait also a day or two for their response.
> > 
> > 
> > Thanks. I agree that the Qt-only widget patch is a good candidate for upstreaming, and I can try to do that separately when I have time. However, I do not want to make this PR depend on that follow-up work.
> > I do not personally use qelectrotech; my motivation here is to restore a working package for nixpkgs users. The package currently does not build on `master`, and another user has already confirmed that this PR fixes the package, including language switching.
> 
> That's nice of you to put this effort for them, so maybe the package maintainer would like to send that patch upstream (it shouldn't be that hard...).
> 
> Also it'd be nice to fix the distinct issues in separate commits here in Nixpkgs if possible.

Done. I split the PR into two commits:
- `qelectrotech: fix Qt-only build`
- `qelectrotech: fix resource paths`

The upstream side is done as well: QElectroTech accepted and merged the no-KF5 fix in qelectrotech/qelectrotech-source-mirror#533.

Until the next QElectroTech release, this keeps the nixpkgs package buildable on master without reintroducing KF5, with the nixpkgs-specific resource path fix kept separate.

Re-tested locally with `nix build`, targeted `nixpkgs-review -p qelectrotech`, and basic `qelectrotech --version` / `--help` smoke tests.
