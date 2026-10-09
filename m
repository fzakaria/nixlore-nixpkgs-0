From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {maintainers,lib}/upgradeGroups: init
Date: Fri, 09 Oct 2026 19:52:26 +0000
Message-ID: <572185.c6088172990@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185#issuecomment-6088172990
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, another half-baked thought, but I'm waiting a few minutes before clicking ‘Comment’ this time.

`updateGroup` might be more naturally a property of `src.meta` rather than `meta`. If there is a package with an `updateGroup`, and an override of that package also exists in Nixpkgs, then the second package would inherit the `updateGroup` from the first by default. That's good if `src` doesn't change in the override, and bad if it does! But if `updateGroup` lives on `src.meta`, the right thing happens either way.

It would be neat if this mechanism applied to all the little `somepackage`/`somepackageFull` pairs, without having to create an explicit `lib.updateGroups.somepackage`. We could possibly do that by auto-generating an `updateGroup`-looking thing on our `src` fetchers.

On the other hand, not every package has a singular `src` to which to attach this. Maybe the logic goes, check `src.meta` and fall back to `meta`? This seems like I'm over-complicating things but I would like to see this cover more cases than just ‘big desktop projects’, if possible — there are many more cases in which one update script affects more than one package.
