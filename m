From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Tue, 30 Sep 2025 22:17:27 +0000
Message-ID: <435964.c3353972358@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3353972358
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a couple perhaps conflicting thoughts.

The first is that if a fetcher like `fetchSavannah` conflicts with upstream's expectation, it's a bad fetcher and shouldn't be offered by Nixpkgs.

@normalcea says:

> CGit offers snapshot support, but it is optional and is not a API interface. Considering that GNU expects distributions to download from their release mirrors, we can't rely on CGit in the same way one can rely on Gitea/GitLab/GitHub.

This makes me think that GNU (who runs Savannah) doesn't expect to have it be the place the thundering herd (Hurd?) descends. If so, let those who wish to use it or _have_ to use it make use of `fetchgit`, `fetchurl`, or `fetchzip` on a case-by-case basis. We shouldn't pave a way that upstream doesn't have the resources provisioned to have paved. (And I've had to retry loading Savannah for multiple _days_ sometimes, so I think it's quite unpaved.)

The situation may have changed recently. I see this on the Savannah homepage, from May of this year: https://lists.gnu.org/archive/html/savannah-users/2025-05/msg00002.html

If we follow this line of thinking, it leads me to believe that we should deprecate `fetchSavannah`. A tool which hurts the users hand every other Thursday ought to be banned from the workshop unless it's quite useful, and this one doesn't meet that bar.

The second thought is taking in @jian-lin's perspective. They say that:

> I think we all agree that `fetchFromSavannah` should only be used when necessary. What we do not agree is how to achieve this goal. Instead of removing `fetchFromSavannah` and then re-introducing it somewhere else, I propose keeping `fetchFromSavannah` and modifying its doc to tell users to only use it when necessary. Sharing is good and vendoring is bad.

In short, things ought to have their right names. `fetchSavannah` fetches from Savannah. Do you want to do that? You should use the tool called that. Is doing so hard to use? That's not the tool's fault: you only _thought_ you wanted to fetch from Savannah, and were wrong about that.

I find this somewhat compelling. No need to rock the boat if someone outside the tree uses the thing: just keep on trucking along. The use inside Nixpkgs has been removed, so the misalignment with upstream has been fixed.

## Judgement

In the end, I still lean more towards deprecating this specific fetcher than I do making use of it. But I don't want to go over @jian-lin's :x: vetoing that. So unless they change their mind, I think we don't deprecate.
