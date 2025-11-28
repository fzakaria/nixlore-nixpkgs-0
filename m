From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: 0.8.7 -> 0.9.0
Date: Fri, 28 Nov 2025 19:32:13 +0000
Message-ID: <465805.c3590203112@nixpkgs.nixlore.dev>
In-Reply-To: <465805@nixpkgs.nixlore.dev>
References: <465805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465805#issuecomment-3590203112
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spent some time on this today after work, blank window. Things I've tried thus far leading to the same result:

- Tested against the app.asar archives found in the archive's in the release assets, same issue. 
- Removing all configuration files (~/.winboat, ~/.config/winboat, as well as the folder I selected for storing the winblows images)
- Tested with electron_37
- I should get some sleep and update this when I am a little less drowsy.
- Surely I wouldn't have to read the full changelog to see what changed... right? (git bisect time)

Frustrating to debug since there's hardly anything in the logs.

### Git bisecting

- 41faff876c48ec457499785803093c5638765a89 => this is around the time npm broke  package.lock upstream, smh BAD (check point to mark as good later in the event the blank issue didn't start here?)
- 690ae047e9654af4e5e23e1c3858ba5f15a14763 => BAD (same reason as above)
- b6fdafc4ee1dea2987ae3c8c33ad7580962dfa88 => BAD (same as above T-T)
- 30600f45fbcb36dd11261dc3a4e9d545dd895ad4 => BAD (same as above, looks like bisecting this is proving to be useless, npm broke at the worst possible time :/)
