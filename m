From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Sun, 23 Jul 2023 22:28:15 +0000
Message-ID: <238557.r1542404857@nixpkgs.nixlore.dev>
In-Reply-To: <238557@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#pullrequestreview-1542404857
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the extra untested code path is a problem. I'd prefer to switch everyone to the more efficient way.

I suppose one way that might break is if someone relies on `"$(/nix/var/nix/profiles/system-$n-link/sw/bin/nixos-version)"`.

Could we detect such an invocation and make it fail?
Otherwise it would give the wrong result.

Alternatively, you might be able to find the correct version based on `$0`.
