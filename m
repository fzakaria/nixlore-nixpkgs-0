From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: add header feature to nrd to inject a custom headers
Date: Fri, 26 Jun 2026 13:40:30 +0000
Message-ID: <535662.c4810110018@nixpkgs.nixlore.dev>
In-Reply-To: <535662@nixpkgs.nixlore.dev>
References: <535662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535662#issuecomment-4810110018
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems we need to merge renderer changes before the usage changes. doc/default.nix imports a pinned nixpkgs version from ci/default.nix. 

For working on the renderer this is a bit annoying / extra hussle.

Steps/gates to merge this simple change:

- merge the nrd changes (first commit of this  PR)
 
- nrd change makes it into unstable channel
- unstable channel is not broken.
- somebody needs to bump ci/pinned.json

- merge the --header invocations  (second two commits of this PR)

- changes make it into unstable channel 
- unstable channel is not broken.
- somebody needs to bump flake.lock in nixos-homepage

Seems like lot of bumping and channel unblocking to me for what should be trivial doc-changes
