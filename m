From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] ci/default: adjustments for removal of Nix 2.3
Date: Tue, 12 Aug 2025 10:11:08 +0000
Message-ID: <433053.c3178690038@nixpkgs.nixlore.dev>
In-Reply-To: <433053@nixpkgs.nixlore.dev>
References: <433053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433053#issuecomment-3178690038
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lib tests are failing because of insecure Nix 2.3. That's because I had not removed `nixVersions.minimum` from the lib tests. Soon, after the next pinned update, Nix 2.3 will not be available anymore in that pin. Thus, we can't test lib tests with Nix 2.3 anymore.

I'll adjust the first commit and also backport the change to lib/tests.
