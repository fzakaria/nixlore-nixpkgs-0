From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bitwig-studio-beta: init at 6.2 Beta 1
Date: Thu, 10 Dec 2026 23:16:10 +0000
Message-ID: <600436.c7603755577@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436#issuecomment-7603755577
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210231610.W_FjbJi45zY13SMp7bMbWXdwaVdFSw1Gv5QEg-EyoH4@z>

Everything else looks good to me with the exception of `passthru.updateScript` -- I'm still brainstorming the best way to go about that before opting to remove it and have us stick with manual version bumps. The challenge is having it detect that there is a new version in the first place since we can't reuse the script from stable. I'm thinking we might be able to make something using https://www.bitwig.com/whats-new/

The `What's New` page seems to say when a version is in beta and the `Availability` section links to the changelog (e.g. `https://downloads.bitwig.com/6.2%20Beta%201/Release-Notes-6.2-Beta-1.html`) which we could use to scrape what beta iteration is the latest (Beta 1, Beta 2, etc.)
