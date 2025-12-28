From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: set system defaults dir to /etc/podman-desktop
Date: Sun, 28 Dec 2025 19:23:22 +0000
Message-ID: <466963.c3694978378@nixpkgs.nixlore.dev>
In-Reply-To: <466963@nixpkgs.nixlore.dev>
References: <466963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466963#issuecomment-3694978378
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdrage Thanks for the comment. I think you may misinterpret some of `/usr/share` -> `/share` changes in nixpkgs. A NixOS installation have neither `/usr/share` nor `/share` paths. What is happening there is a change that is isolated to a package `/nix/store/<package-dir>` path. In these regards, the immutable nature of `/usr/share` doesn't change - both the former (on conventional Linux) and the latter (on NixOS - under `/nix/store`) are immutable and not meant to be changed.

---

As you alluded in the upstream discussion, we can document this NixOS only behavior in upstream docs to solve discoverability problem. I am ok with it and will ~~merge~~ approve the patch.

I still don't think it makes sense for NixOS being the only Linux distribution that would configure Podman Desktop in FHS compliant manner, but it's up to upstream to weigh on the benefits of FHS compliance vs other considerations.

Thanks!
