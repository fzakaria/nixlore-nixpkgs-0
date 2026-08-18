From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Tue, 18 Aug 2026 13:41:25 +0000
Message-ID: <550073.c5329024149@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#issuecomment-5329024149
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'm not using Bonfire myself, so I've only tested it with nixosTests.bonfire.

I know you've put a bunch of work into this, but if you're not a user of this complex stack then who is? Why are they not the ones adding this package? Who will maintain it moving forward if they have no vested interest in it being in nixpkgs? There are layers upon layers of workarounds here, and it seems incredibly fragile to me. When the next update breaks who will fix it? What about the one after that? I understand the other repo was archived, but that doesn't necessarily mean nixpkgs is the best place for it if there are no users.

As an aside, you're in the github ngi team, but not in the team-list.nix file. At first I thought you were submitting this for other people to maintain.

The workarounds for deps_nix pulling in a completely different toolchain are frankly gross. I would prefer to see a fix submitted upstream to deps_nix to (optionally?) make the generated file acceptable in nixpkgs. This would be more valuable than hacking around the code we're committing here in nixpkgs. Have you pursued this?

Do we really need to vendor all these Cargo.lock files? I understand the lumis situation and have worked with upstream to resolve that, but the latest release isn't quite right. For the others though, can we not use cargoHashes instead?

Back to maintainability, I think this is bordering on or already is unmaintainable. While there are downsides to using mixFodDeps, a large portion of this PR would disappear if that was used instead, and would set future maintainers up for success. I fear this sets them up for failure and I am worried this will rot in nixpkgs accordingly. As someone who frequently builds all elixir/erlang packages, I'm concerned about what you've submitted here.
