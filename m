From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rgx: 0.9.0 -> 0.10.1, enable PCRE2 engine
Date: Thu, 09 Apr 2026 00:53:04 +0000
Message-ID: <507358.c4210719312@nixpkgs.nixlore.dev>
In-Reply-To: <507358@nixpkgs.nixlore.dev>
References: <507358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507358#issuecomment-4210719312
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything seems to just work fine.
The CVE thing is a real doosie as far as i can see. The warning/block feature was implemented in https://github.com/brevity1swos/rgx/commit/cb76117371beeb70cf6ed24d056b23ce2debc33b due to https://github.com/brevity1swos/rgx/issues/60. They seem to make use of the `pcre2::version()` from the pcre2 crate here: https://github.com/BurntSushi/rust-pcre2/blob/9f269262a71d88605c67bd3fcc8633970aa6ad81/src/ffi.rs#L31.

Here is the dumb part: it seems the version string is stored in the constants `PCRE2_MAJOR` and `PCRE2_MINOR` which are hard-coded in the crate `pcre2-sys` to be `(10, 45)` here: https://github.com/BurntSushi/rust-pcre2/blob/9f269262a71d88605c67bd3fcc8633970aa6ad81/pcre2-sys/src/bindings.rs#L4.

That means this is essentially useless and will always trigger. We should consider patching that out.
The issue and pr commit also seems a bit too verbose for a human and unnatural was probably done by AI.
