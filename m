From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vikunja: add user/group, allow secret management
Date: Fri, 13 Mar 2026 14:54:22 +0000
Message-ID: <499488.c4055756424@nixpkgs.nixlore.dev>
In-Reply-To: <499488@nixpkgs.nixlore.dev>
References: <499488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499488#issuecomment-4055756424
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix store and therefore the nixos (source-) repo is world readable! Everything!

Every input source must be present at build time, part of the repo and will be secured via the hash/tree.

Thats absolutely awesome in terms of if security - because you must encrypt every secret at rest. There is no place to hide, no security by obscurity in nixos. 

You need a dedicated service like agenix or soaps, that is able decrypt and share at runtime secrets. 

The service must present and must know the target uid/gid before the subscriber service like vikunja starts. 

A systemd dynamic user will not be able to access anything outside its own namespace and will generate a dynamic internal runtime only uid/gid. 

Thats why we need a real user/group account in this case. 

As soon it's implemented we can work out together some wiki entries with real world examples for vikunja authelia oidc  integration, jwt token, ...
