From: "wykurz" <wykurz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: Eval using the current stdenv, not another one
Date: Thu, 19 Nov 2026 04:24:50 +0000
Message-ID: <590079.c6999646440@nixpkgs.nixlore.dev>
In-Reply-To: <590079@nixpkgs.nixlore.dev>
References: <590079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590079#issuecomment-6999646440
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that pkgsStatic.rcp is the supported interface for explicitly requesting a static build, and I’m open to making the package expression respect the supplied build environment.

The requirement I’m trying to preserve is a portable deployment daemon in the default installation. The local client doesn’t itself need to be static. --auto-deploy-rcpd transfers only the daemon executable, so switching that daemon to a normal nixpkgs dynamic build changes an existing feature for users deploying to non-Nix hosts.

I found that scuba packages a static helper for execution in unknown Docker environments. Would that be an appropriate model here—an ordinary client with a static deployment helper? I understand this would still require the static environment; I’m asking whether this functional requirement justifies that dependency, or whether there’s another supported packaging approach that preserves the feature.
