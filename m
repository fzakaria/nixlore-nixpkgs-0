From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnutar: enable strictDeps, cleanup
Date: Wed, 25 Mar 2026 17:55:25 +0000
Message-ID: <503199.c4128596390@nixpkgs.nixlore.dev>
In-Reply-To: <503199@nixpkgs.nixlore.dev>
References: <503199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503199#issuecomment-4128596390
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add it as a separate (first in the series) commit then?

I'm not sure if that's that right way to do this.  I think the reason nixpkgs-vet was failing was because the by-name overlay now defines gnutar, and having
it also inherited from `prevStage` causes `unsafeGetAttrPos` to return a
location.  So I think it's the best to keep it in the same commit as the `pkgs/by-name` migration.
