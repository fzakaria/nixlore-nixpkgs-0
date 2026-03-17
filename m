From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: rename jellyseerr to seerr
Date: Tue, 17 Mar 2026 09:08:46 +0000
Message-ID: <450093.c4073406744@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093#issuecomment-4073406744
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that the hardest part of this change will be to find a strategy to migrate legacy users who have state in `/var/lib/jellyseerr` to the new `/var/lib/seerr` location.

I have not seen (so far) modules doing this and if people know of past examples of such migrations done well, linking contributors to past examples could be useful to make forward progress here.

I'm not sure, perhaps a systemd unit could look for the old path and copy it over. Or, perhaps if people set `services.jellyseerr` (legacy configuration) then the module should simply error out and warn people of a need to migrate state (and potentially static users) to the new location (and once done, set `services.seerr`). e.g. be extremely explicit about the breaking change.

Ideally we shouldn't break people who use persistence (bind `/persist/var/lib/jellyseerr` to `/var/lib/seerr`) or at least error out on them upon upgrade of the need to update. But perhaps that's too hard to do.
