From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: add apparmor paths for new go runtime
Date: Wed, 05 Nov 2025 20:23:44 +0000
Message-ID: <444413.c3493211063@nixpkgs.nixlore.dev>
In-Reply-To: <444413@nixpkgs.nixlore.dev>
References: <444413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444413#issuecomment-3493211063
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still no new apparmor release, but it is ZHF season.

Pinging apparmor people (from maintainers/team-list.nix): @ju1m @thoughtpolice @LordGrimmauld

Alternative approach: I could add the [the upstream apparmor commit](https://gitlab.com/apparmor/apparmor/-/commit/01f6dd375538bce72126da05ff4da3f2260e5683) as a patch to libapparmor and change the abstraction in *nixos/modules/security/apparmor/includes.nix* to `include "${pkgs.apparmor-profiles}/etc/apparmor.d/abstractions/golang"`. That way the abstraction does not need to be touched on the next apparmor version bump.

Either way requires small manual effort on the next apparmor release. Dropping the patch *or* changing the abstraction. I am willing to do the PR for that.
