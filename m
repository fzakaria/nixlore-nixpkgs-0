From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Delete duplicated code and make mkCoqDerivation a wrapper on top of mkRocqDerivation
Date: Fri, 10 Jul 2026 15:59:55 +0000
Message-ID: <537856.c4937155801@nixpkgs.nixlore.dev>
In-Reply-To: <537856@nixpkgs.nixlore.dev>
References: <537856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537856#issuecomment-4937155801
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am surprised that this has changed the derivations and required rebuilding
> 
> It would be nice to understand this. That might help explaining the regression in `coqPackages_8_20.simple-io`.

One cause turns out to have been that `ROCQPATH` was set. I've unset it when `useCoq` is `true` and now `simple-io` builds again... I haven't checked if this makes all the derivations identical to what they were before that change, but I guess CI will tell us soon enough.
