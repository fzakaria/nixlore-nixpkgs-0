From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sun, 26 Jul 2026 02:36:39 +0000
Message-ID: <545650.c5081649111@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5081649111
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been investigating it a bit, and seeing some segfaults and incorrect `mwrank_get_precision()` behavior. Current hypothesis is that disabling threads on `ntl` dependency leads to incorrect compilation and linking, as `ntl` compiled with threads is also present as a transient dependency via `eclib` and a few other libraries. Investigating.
