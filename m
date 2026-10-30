From: "foliant755" <foliant755@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdePackages.kitinerary
Date: Fri, 30 Oct 2026 09:13:33 +0000
Message-ID: <580478.c6519223914@nixpkgs.nixlore.dev>
In-Reply-To: <580478@nixpkgs.nixlore.dev>
References: <580478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580478#issuecomment-6519223914
X-GitHub-Login: foliant755
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed: KDE commit 4b045ba2 applies cleanly to kitinerary 26.04.3 and fixes the build on release-26.05 (tested via overlay on 26.05.20261029.6f06d20, x86_64-linux; kdepim-addons builds against it as well). It is already part of kitinerary 26.08, so only release-26.05 needs the patch.

Overlay used as a workaround until this is fixed:

kdePackages = prev.kdePackages.overrideScope (kfinal: kprev: {
  kitinerary = kprev.kitinerary.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./kitinerary-poppler-26.08.patch ];
  });
});

(patch file: https://github.com/KDE/kitinerary/commit/4b045ba2c8b2bda899a7ef77a3a68666d62a8423.patch)

This was worked out with the help of an AI assistant (Claude); the build was run and verified locally.
