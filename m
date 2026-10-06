From: "alikhamze" <alikhamze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Tue, 06 Oct 2026 17:29:31 +0000
Message-ID: <539560.c6021775821@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-6021775821
X-GitHub-Login: alikhamze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm in agreement with @Scrumplex and @diogotcorreia here this should not be backported like this. As it is a breaking change. Feel free to create a new package for immich 3 which or a custom patch for just the CVE.

This approach also raises the question of what happens when unstable is merged into 26.11 for the next release--having two different immich packages for v3 is obviously silly.

I'm of the opinion that security fixes should always be backported. That the current version of immich is no longer in the nixpkgs cache (because it is labeled insecure, I think?) and now has to be built locally is yet another reason that v3 should be (and should already have been) backported.


> Would we really rather let users use insecure packages to apply updates with their current config or pull from unstable rather than just update the package in a supported OS release? At this point it would be better to just use a Docker image instead of native nixpkgs to be more secure since we would actually get updates...
> 
> This is just terrible thinking.

Seconded.
