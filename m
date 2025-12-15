From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchurl, fetchgitlab: fix curlOpts extension"
Date: Mon, 15 Dec 2025 09:47:30 +0000
Message-ID: <470831.r3577304034@nixpkgs.nixlore.dev>
In-Reply-To: <470831@nixpkgs.nixlore.dev>
References: <470831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470831#pullrequestreview-3577304034
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for clarifying and reverting! Sorry for the confusion.


> However, curlOpts is only passed as a Bash array if it is specified as a list

I still think the bash code should attempt to _handle_ it being an array if we still permit it to be passed as a list. If the bash code doesn't handle it being an array, then the warning ought to be a throw.

In this case that probably means using `${curlOpts[*]}` expansion?

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
