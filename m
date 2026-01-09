From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: run the update-users-groups script in a systemd service
Date: Fri, 09 Jan 2026 09:35:22 +0000
Message-ID: <475306.c3728083764@nixpkgs.nixlore.dev>
In-Reply-To: <475306@nixpkgs.nixlore.dev>
References: <475306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475306#issuecomment-3728083764
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a fan of this.
> 
> I think we should get rid of the perl script altogether alongside the activation scripts. IMO Userborn should become the default.

I agree, but in order to do that we need:
1. A script to import disabled users and groups from the current JSON file to the files used by userborn
2. A solution for subuid and subgid mappings, which userborn doesn't manage
3. A solution for nixos-enter

I think we can change the default once we have those.

This PR is a stop-gap solution to get this off of the critical path to deprecate activation scripts.
