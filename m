From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: use uid/gid instead of user/group
Date: Mon, 05 Jan 2026 03:07:12 +0000
Message-ID: <474136.c3708785573@nixpkgs.nixlore.dev>
In-Reply-To: <474136@nixpkgs.nixlore.dev>
References: <474136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474136#issuecomment-3708785573
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we achieve this without relying on deprecated, hard coded user IDs? Ideally we would want to remove them and fix this issue at the same time.

Ideally these generated acl files should be loaded directly from nix store. Actually this was exactly what we did until #259937, when upstream added warnings on lax permissions or mismatched owners.

Alternatively, we could copy acl files to /run at runtime and set permissions to make mosquitto happy. But this will add more shell scripts.
