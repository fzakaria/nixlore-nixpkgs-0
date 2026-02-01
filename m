From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: 1.15.0 -> 1.16.0, support building w0vncserver
Date: Sun, 01 Feb 2026 10:11:55 +0000
Message-ID: <485823.r3735463335@nixpkgs.nixlore.dev>
In-Reply-To: <485823@nixpkgs.nixlore.dev>
References: <485823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485823#pullrequestreview-3735463335
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this improvement!  Unfortunatelly, I am not yet a Wayland user, so **I cannot test the new `w0vncserver`**.

Nevertheless, I can confirm that with the pull request at hand, `vncviewer` still works as expected (tested analogous to https://github.com/NixOS/nixpkgs/pull/483228#pullrequestreview-3701416435).

I have two suggestions for (formal) improvement, which I explicitly consider non-blocking for this pull request, so feel free to ignore them:

*   To support easy bisections and reverts, you can split the cleanup-like modification (`replace-fail`, `cmakeFeature`) into a separate commit placed *before* the w0vncserver commit (i.e., near to the base of the branch).
*   You can cherry-pick [@r-ryantm's commit](https://github.com/NixOS/nixpkgs/pull/483228/commits/340d3540c0954d122f648a5ca3e72035d7dac20a) instead of recreating it, which would keep the commit's author and thereby give credit to @r-ryantm.

Maybe someone who's already using Wayland can add a review.  Otherwise, I suppose that `w0vncserver` works for you, so I have no objections to this pull request being merged.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
