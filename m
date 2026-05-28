From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellijPlugins: implement centralized updater
Date: Thu, 28 May 2026 15:36:01 +0000
Message-ID: <525143.r4382418361@nixpkgs.nixlore.dev>
In-Reply-To: <525143@nixpkgs.nixlore.dev>
References: <525143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525143#pullrequestreview-4382418361
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, I may not have been clear in my original comment. We generally do not want meta packages that are visible to users for things like this

Also, this kinda wastes some ryantm compute time I think. Ryantm maintains a recency list of packages that it has updated. If we only implement one large plugin update, then it will run for all plugins every time it's ran (potentially causing rate limiting due to the number of plugins you've added in the other PR) as well as potentially causing long gaps between package bumps. 

I think the preferable solution is to set an overridable update script in passthru that updates per package. It will play much nicer with the bot
