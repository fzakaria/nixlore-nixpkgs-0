From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: enable bitwuzla support
Date: Fri, 27 Feb 2026 12:47:28 +0000
Message-ID: <493005.c3972788687@nixpkgs.nixlore.dev>
In-Reply-To: <493005@nixpkgs.nixlore.dev>
References: <493005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493005#issuecomment-3972788687
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> smtml supports couple other solver backends

Indeed, but for now, the OCaml bindings for these solvers are not packaged in nixpkgs (except for Alt-Ergo but it's a nonfree package and adding it would be annoying), I plan to package them.

> i think the best way is to add flags like enableZ3 enableCVC5 enableAltErgo etc. with default values to bring in the optional deps
> i wont block on this, but this should at least be addressed in a future pr

Is there a reason not to enable all solvers by default? We are currently adding a "SMTzilla" solver to smtml and it basically choose the best solver dynamically for each tasks and I think most people are going to use it this way in the future, and in this situation, you want all solvers by default to get the best results.
