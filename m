From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: 8.1.2 -> 8.2.2
Date: Sun, 11 Jan 2026 14:24:47 +0000
Message-ID: <478821.c3734634535@nixpkgs.nixlore.dev>
In-Reply-To: <478821@nixpkgs.nixlore.dev>
References: <478821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478821#issuecomment-3734634535
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieracDelta @matteo-pacini I've changed the Maven dependency fetcher to not use the offline mode anymore as that just caused lots of trouble and was a major hurdle towards reproducibility. Partially also because NzbHydra2 uses lots of interconnected modules in the same directory.
In the current PR, I even managed the included github-release-plugin to build correctly (we don't need this at all, but not building it is a bigger hassle, so it's nice that it's finally working). Required some fiddling in the fetched artifacts though as Maven stores a lastUpdated timestamp deep in its repository, hence the xmlstarlet command.
