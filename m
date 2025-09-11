From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Thu, 11 Sep 2025 18:44:45 +0000
Message-ID: <442049.c3282220715@nixpkgs.nixlore.dev>
In-Reply-To: <442049@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#issuecomment-3282220715
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah i am slightly struggling with git, sry

All good! Another thing to add; I tested the package, and it is missing libraries such as `fpcalc`. In the repo they mention to include `Chromaprint` as a dependency, which is currently missing in your package. You can pass it as such:

`dependencies = [ chromaprint ];`

The issue is, while it is packaged in the repo, `chromaprint` relies on `m2r`, which has been marked as broken (no updates in the source itself since 2023, and similarly in nixpkgs). On top of that, it (and the newer fork, `m2r2`) relies on an old version of `mistune` (0.8.4 from my understanding), while the current releases are at 3.x.

That is to say, you will have to specifically get the aforementioned version of `mistune`.
