From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Thu, 23 Oct 2025 09:17:12 +0000
Message-ID: <452275.c3435903269@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3435903269
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please just use buildEnv, you are prioritizing something that does not matter in a broken manner and are just increasing the transient closure size if someone builds it from source.

Why in a broken manner? I've tried building and running this both on `x86_64-linux` and `aarch64-darwin` and seems to work.

However when you have multiple substituters configured and closures with many paths nix becomes slow because it potentially has to perform an http request for each path for each substituter. This is why I don't want to light-heartedly add ~250 paths to the runtime closure.

Also doing this I'm not increasing the runtime closure size (it's still ~250MB as on `master` right now) but only the build closure and honestly I believe that almost everybody uses at least `cache.nixos.org` and however, even if they weren't, running the garbage collector would remove the extra transient paths.

So I'm sorry to disagree but in my opinion this is a fair optimization worth the price of having a bigger build closure. For this reason, unless you convince me, I would like to get a third opinion here.
