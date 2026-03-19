From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Thu, 19 Mar 2026 16:15:21 +0000
Message-ID: <496960.c4091380189@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4091380189
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I migrate nim_lk to `buildNimPackage`?

No you should not. It builds and the package is written with the sbom generation in mind. So long as  `buildNimSbom` and `nim_lk` exists in `nixpkgs` it should use `buildNimSbom`.


> Nim_lk is broken when you run it augh... From a simple nix build -f . nim_lk.src --no-link Need a better system I feel,

I can't reproduce this using the most recent commits before the last force push with stdenv changes.
