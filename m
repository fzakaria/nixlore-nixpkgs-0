From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: don't check config
Date: Sat, 06 Jun 2026 15:15:34 +0000
Message-ID: <512679.c4639382992@nixpkgs.nixlore.dev>
In-Reply-To: <512679@nixpkgs.nixlore.dev>
References: <512679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512679#issuecomment-4639382992
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather not do that: doing `haproxy -c` immediately before starting the service and falling over if there are errors (the status quo) isn't better than just trying to start the service and falling over if there are errors. `postgresql.checkConfig`, on the other hand, operates at compile time and so meaningfully shifts that error detection left. Something like that - checking the HAProxy config when building the NixOS configuration, with an opt-out for stuff that doesn't work with `haproxy -c` like inherited FDs and env vars - might be cool as well, but I think it's very separable and that removing the `haproxy -c` from the unit is something we want to do anyway because, as noted, it has false positives.
