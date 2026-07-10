From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: refactor into one derivation, 1.0.33.0 -> 1.0.35.0
Date: Fri, 10 Jul 2026 18:31:45 +0000
Message-ID: <540204.r4674061635@nixpkgs.nixlore.dev>
In-Reply-To: <540204@nixpkgs.nixlore.dev>
References: <540204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540204#pullrequestreview-4674061635
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, @dotlambda!

This is not a blocking comment. You've already got a shipit, and I'm not trying to hold that up.

Could someone explain to me why this is preferable? I'm of the opinion that smaller, more targeted derivations is preferable. With this change, we're now putting both the dotnet tooling and the nodejs derivation in a single build sandbox: increasing the changes of them fighting over something, and making iteration slower if you're just tweaking the backend or the frontend. I know this isn't a multiple-output derivation, but I interpret [this part of the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output) as saying the same thing ("smaller, more targeted derivations are preferable if it's not too much work"):

> The reduction effects could be instead achieved by building the parts in completely separate derivations. That would often additionally reduce build-time closures, but it tends to be much harder to write such derivations, as build systems typically assume all parts are being built at once. This compromise approach of single source package producing multiple binary packages is also utilized often by rpm and deb.
