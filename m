From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Fri, 26 Sep 2025 13:28:40 +0000
Message-ID: <444821.c3338736215@nixpkgs.nixlore.dev>
In-Reply-To: <444821@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#issuecomment-3338736215
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@normalcea  I wanted to raise a concern regarding the new license and how it applies to nixpkgs packaging.

The upstream license has changed to CC BY-NC-ND 4.0, which is quite restrictive:

**ND (No Derivatives):** prohibits distribution of modified versions. Packaging in nixpkgs usually involves patches, build system changes, or altered defaults, which could be considered derivative works. Even distributing compiled binaries might fall under this restriction.

NC (NonCommercial): forbids use in commercial contexts, which is difficult to guarantee given that NixOS and nixpkgs are used in both personal and enterprise settings.

BY (Attribution): requires clear attribution, which we’d need to ensure is satisfied.

Given these restrictions, is it legally safe for nixpkgs to reintroduce this package?
Even if we don’t provide prebuilt binaries, Hydra and binary caches may end up distributing them, which could violate the ND clause. And marking the package as `unfree` in metadata doesn’t resolve the underlying license restrictions.

Please let me know if I am missing something here, or if there is a clear way for us to avoid a licence violation.
