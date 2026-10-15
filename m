From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinchflat-ngx: init at 2026.10.15
Date: Thu, 15 Oct 2026 17:35:09 +0000
Message-ID: <573009.r5536875167@nixpkgs.nixlore.dev>
In-Reply-To: <573009@nixpkgs.nixlore.dev>
References: <573009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573009#pullrequestreview-5536875167
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't currently have plans on extending the module for PG support. I'd be open to reviewing a PR that does so, but I'm personally ok with the sqlite db for now.

SGTM. I might open one eventually. I'm also personally OK with sqlite, but the option would be nice. SHould also be easy to set a `stateGuard` and use psql by default for newer state versions.

> If someone is touching the module though, I'd encourage renaming extraConfig -> settings. :)

Good call, will keep in mind.

---

I've updated my instance, everything seems to work as intended. However, I did run into the default 90s `TimeoutStartSec` limit on the systemd service, due to the DB migrations taking longer than that on my not-super-powerful VM. I imagine other people might have similar issues, so to prevent DB corruptions, please raise the timeout to, idk, 10min?

Besides that, I only have a couple small nits in the comments (most of which are also present in the non-ngx package 🫠 ). 

I wouldn't mind being added as a co-maintainer, but, up to you. If you'd prefer to maintain this by yourself, I won't make a scene 😄
