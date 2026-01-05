From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: set argv to unwrapped binary name
Date: Mon, 05 Jan 2026 10:24:36 +0000
Message-ID: <476929.c3709830391@nixpkgs.nixlore.dev>
In-Reply-To: <476929@nixpkgs.nixlore.dev>
References: <476929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476929#issuecomment-3709830391
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went down the rabbit hole of figuring out where this got introduced, and ended up at https://github.com/NixOS/nixpkgs/commit/f65b692a07bbfc83a43244bca73fd658e618be73 (by @vcunat)

A test invoking `firefox --version` was added in this commit, which seemingly caught issues, so if we can get all the way up to displaying `about:support`, I'd argue whatever this was mostly copied over throughout history, and whatever it was supposed to workaround is not needed anymore.
