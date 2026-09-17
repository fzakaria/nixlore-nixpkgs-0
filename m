From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeweb: drop
Date: Thu, 17 Sep 2026 10:03:26 +0000
Message-ID: <564151.r5234025077@nixpkgs.nixlore.dev>
In-Reply-To: <564151@nixpkgs.nixlore.dev>
References: <564151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564151#pullrequestreview-5234025077
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

i briefly skimmed upstream code, specifically diffs between the version we had and what they published this year because people voiced concerns about dev-gone-rogue.

https://github.com/keeweb/keeweb/compare/v1.18.7...v1.18.9

Looking at that, there is plenty of monstrosities making this entirely unfit for anything security-critical. Good things passwords aren't security-critical! Oh wait...

- replaces characters in password display
- ancient electron
- blindly downloads plugins
- firefox integration was pulled and republished (it now has a different id)
  - i did not look at the new plugin
  - i don't like this, especially unannounced
- migration scripts are not atomic and may cause issues on upgrades
  - not a security issue, but potentially a reliability issue
- extensive use of docker and emoji with little regard to what actually makes sense
  - LLM-infested slopware now?
- we use a repackaged .deb
  - harder to audit, and we'll always be stuck on their electron version they bundle in CI

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
