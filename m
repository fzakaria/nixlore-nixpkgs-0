From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Sat, 23 Aug 2025 10:50:01 +0000
Message-ID: <435547.c3216702485@nixpkgs.nixlore.dev>
In-Reply-To: <435547@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#issuecomment-3216702485
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just added the `test.yml` workflow file to the conditions in `test.yml` it self - if the file changes, it needs to be tested, too.

Other than the stuff mentioned above, I'm hoping this will also help with unnecessarily scheduled jobs in haskell-updates. Currently, the pull_request trigger fires in #429810 all the time, even though the "Files" tab doesn't show any changes to the workflows. Seems like the `paths:` trigger for `pull_request` works on a different idea of "diff" between base and head. Probably similar to the "is there a merge conflict or not?" thing. With the new approach herein, I'm hoping these jobs won't be scheduled anymore.
