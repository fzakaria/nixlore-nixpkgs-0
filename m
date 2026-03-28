From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Sat, 28 Mar 2026 23:06:58 +0000
Message-ID: <442943.c4148980235@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#issuecomment-4148980235
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooof, okay so Git history was (maybe still is) a bit of a mess, but I think I've not broken anything while switching plugin packaging from `node2nix` over to what each plugin requires to be packaged x-]

:warning: `prettier-plugin-ruby` is (and was) having run-time issues, feels like I'm missing something to satisfy its Ruby/Gems dependencies.  Also `installPhase` there is kinda a cop-out... so help there would be very much appreciated!

`prettier-plugin-xml` kinda bothers me, upstream unpublished a version on GitHub but rolling back to what's available causes NodeJS to lose its composure, `import ... assert` vs `import ... with` nonsense, so for now I'm targeting the latest Git commit hash

But other than that three out of four plugins seem to work, I checked manually 'em by yoinking some of the test files (-;

## Updates

### 2026-04-01 22:15

No fooling 'round, all four now work, and work with Vim too!
(I use Vim BTW™)

I'm not totally happy with the `patchPhase` stuff done to `plugins/prettier/plugin-ruby/default.nix` as it feels brittle, but I am happy enough that it works and doesn't prevent consumers from customizing it on a per-project basis.  So, unless I read otherwise, I think this PR is (finally) ready for review and maybe even some (more) squashing too
