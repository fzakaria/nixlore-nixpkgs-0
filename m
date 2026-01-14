From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbluray: enable all features by default
Date: Wed, 14 Jan 2026 00:40:15 +0000
Message-ID: <469552.c3747164231@nixpkgs.nixlore.dev>
In-Reply-To: <469552@nixpkgs.nixlore.dev>
References: <469552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469552#issuecomment-3747164231
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> withJava was originally defaulted to false in 1a4bb0ef9b4abc14325541ce2f145c364838de12 the closure size is no longer significantly larger (41MB vs 45MB)

i'm actually seeing the closure go from 40.11 MiB to 860.81 MiB (based on `nix-tree $(nix-build -A libbluray)`), almost entirely due to the new runtime dependency on `openjdk`.

> withAACS has defaulted to false since the package's inception in 2012 with no explanation. 383ec69fb68ed9782f2dc758bd479680f233a341
>
> withBDplus has defaulted to false since it was added in 2015 with no explanation. a5fc6f702e0ed5fca2b171ea3c5dcb6f9da8dfb4

`withAACS=true, withBDplus=true, withJava=false` gives a closure of 43.02 MiB. so the `withAACS` and `withBDplus` changes seem pretty reasonable to me; i'd want to understand more about the java component before changing the `withJava` default though.
