From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openonload,tcpdirect}: init at 9.0
Date: Mon, 29 Sep 2025 14:11:50 +0000
Message-ID: <443738.r3279540678@nixpkgs.nixlore.dev>
In-Reply-To: <443738@nixpkgs.nixlore.dev>
References: <443738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443738#pullrequestreview-3279540678
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I pushed a [bunch of changes](https://github.com/NixOS/nixpkgs/compare/707c681d95abbafda47373304fa1c8bbc42dad73..6e101e57444e68eab5a771e9d28a37e387ee3150), including:
- Because we shouldn't merge already-outdated versions, a version upgrade of openonload from 9.0.1 to 9.0.2, <s>and of tcpdirect from 9.0.2.45 to 9.0.2.47</s>. Can you please test this, @balsoft / @YorikSar?
- <s>Fixed the tcpdirect update script to only update to versions in the 9.* series, to ignore the 8.* series</s>
- Split the dependencies into `buildInputs`/`nativeBuildInputs`/`checkInputs`/`nativeCheckInputs`. I used `strictDeps = true` to figure out what needs to go where, though I didn't leave that in because I don't think cross comp is a big concern here.
- Add pre/post phase hooks to allow customisations
- Elaborate on some code comments

I also left some comments that need further input.

Edit: The <s>striked-through</s> items didn't make it in before the merge, but are available here: https://github.com/tweag/nixpkgs/compare/6e101e57444e68eab5a771e9d28a37e387ee3150..353da97238c6d538cf837c343c92a7c841f50b35
