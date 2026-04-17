From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-plugin-update: only use branch-merged tags
Date: Fri, 17 Apr 2026 17:40:55 +0000
Message-ID: <510948.r4130841446@nixpkgs.nixlore.dev>
In-Reply-To: <510948@nixpkgs.nixlore.dev>
References: <510948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510948#pullrequestreview-4130841446
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I do not believe this is a proper approach. It clones the Git repository of each plugin, which for me takes 1.5-2.5s, so this PR adds an extra 2 seconds * 2200 plugins = 1h + 13min + 20s. You did not notice it, probably because of the cache (which should be cleared since the implementation for choosing tags has changed).

Anyway, if we want to do it, it must be done through API and without Git clones. And I would rather consider this a known issue and wouldn't add a lot of code just to fix a very rare edge case. In case if we encounter it, we can just move the plugin to `non-generated`
