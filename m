From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stats: 3.0.21 -> 3.1.2, fix missing English localization
Date: Fri, 04 Dec 2026 18:15:29 +0000
Message-ID: <597448.r6194320455@nixpkgs.nixlore.dev>
In-Reply-To: <597448@nixpkgs.nixlore.dev>
References: <597448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597448#pullrequestreview-6194320455
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested this on my M1 mac, everything worked as expected

One small thing that would be nice to fix while we're here:

first run setup shows `welcome_message` instead of the welcome text. I reproduced it with 3.0.21 too, so it isn't a regression from this PR

The recursive `.lproj` copy picks up the `en.xcloc` export and overwrites the real English strings

Could we add `-maxdepth 1` to that `find` so it only copies the top-level localization directories?

Reviewed-by: 4evy <4evy@users.noreply.github.com>
