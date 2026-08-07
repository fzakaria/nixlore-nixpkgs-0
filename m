From: "jtrrll" <jtrrll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Fri, 07 Aug 2026 14:06:32 +0000
Message-ID: <542374.c5218071912@nixpkgs.nixlore.dev>
In-Reply-To: <542374@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#issuecomment-5218071912
X-GitHub-Login: jtrrll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Argument ordering change looks good to me, but I'm not sure we want to accept `timedelta` for "old" arguments. Every instance where I introduced a new argument name was because the old argument name contained units, and I think it would be weird if we allowed `retry(..., timeout_seconds=dt.timedelta(minutes=10)`. Maybe we just have to live with the "new" argument names being kwargs only until we can fully remove the old argument names?
