From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] minimal-bootstrap: targeted performance improvements
Date: Mon, 27 Jul 2026 19:08:50 +0000
Message-ID: <546067.r4790577469@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067#pullrequestreview-4790577469
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think the "gross" commit is acceptable. 

The 4-entry table with named variants is arguably more readable than the `optionalString` concatenation it replaces. My testing confirms all four variants produce identical output.

One naming thought. `mapAttrs (_: builtins.toFile "write-text-file.kaem")` gives all four store files the same name, which is fine (contents differ, hashes differ) but slightly obscures which variant a store path is when debugging. If instead they were named by attr (`mapAttrs (n: builtins.toFile "write-text-file-${n}.kaem")`) the name would reveal the usecase.

It's fine as-is, though.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
