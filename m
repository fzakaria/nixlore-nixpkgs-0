From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 25.05 allows max 100 users
Date: Wed, 05 Nov 2025 02:24:30 +0000
Message-ID: <437870.c3488880305@nixpkgs.nixlore.dev>
In-Reply-To: <437870@nixpkgs.nixlore.dev>
References: <437870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437870#issuecomment-3488880305
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just suggested an improvement for autoSubUidGidRange over in another issue: https://github.com/NixOS/nixpkgs/issues/259588#issuecomment-3488760258

That approach may also help here as it allows to use the full range of uids/gids. I basically copied it from what many have been doing when LDAP servers are used. I don't think there are better scaling alternatives.


Edit: It is mostly similar to the one in the above post. But it allow the root user and group to have their own subUid and subGid range by adding 1 the the uid/gid before multiplying with 65536). Otherwise it would evaluate to 0 and have the subUid/subGid overlap with the primary system ids. Also my suggestion derives the gid one from the primary group of the user to bind it to the primary group instead of the users id, as user ids are not the same as group ids and that could cause issues otherwise.
