From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sat, 25 Jul 2026 18:04:40 +0000
Message-ID: <545650.c5079726562@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5079726562
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you determine which test(s) take this long? I think it would suffice to run Sage tests with `-T 3600` and look at the resulting timeouts; then you could run the corresponding tests with `--verbose` to figure out which specific line is taking forever. If you want to run them in the Nix sandbox for reproducibility, you can edit the command line at the end of `sage-tests.nix` to do so.

With this information, we could disable some tests temporarily on aarch64-darwin while we figure out why they're taking so long, as well as search upstream reports to see if this also happens on other distributions.
