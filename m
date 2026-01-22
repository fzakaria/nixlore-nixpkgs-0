From: "otisdog8" <otisdog8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sabnzbd: create intermediate tmpfile for config merge
Date: Thu, 22 Jan 2026 21:02:58 +0000
Message-ID: <482639.c3786672434@nixpkgs.nixlore.dev>
In-Reply-To: <482639@nixpkgs.nixlore.dev>
References: <482639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482639#issuecomment-3786672434
X-GitHub-Login: otisdog8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems reasonable at a glance. I'd recommend not overwriting the config file though unless the user opts in (for older stateVersion). Something like:
```nix
useNewSettings = lib.mkDefault (stateVersion >= 26.05);
```
Then you could mark useNewSettings being false as deprecated, so people will know they have to migrate. I think the config merging could break or overwrite data in a number of new and confusing ways, so it would be best to disable it entirely for people on older stateVersions.
