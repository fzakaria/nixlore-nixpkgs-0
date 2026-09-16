From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dms-shell: remove optional dependency options
Date: Wed, 16 Sep 2026 07:07:34 +0000
Message-ID: <563323.c5693451282@nixpkgs.nixlore.dev>
In-Reply-To: <563323@nixpkgs.nixlore.dev>
References: <563323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563323#issuecomment-5693451282
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that this `enable` design is not the best. The problem is though, some of these features may be very important, like `matugen`, which is the basis of all DMS theming. Maybe we should make some of these deps into a wrapper instead, or make something like [`environment.gnome.excludePackages`](https://search.nixos.org/options?channel=26.05&query=gnome.&type=options#show=option%253Aenvironment.gnome.excludePackages)?

I agree that simply dropping all default dependencies may be too aggressive, especially for `matugen`.

I was also considering whether `matugen` should be treated more like the existing `quickshell.package`, but that could introduce another feature toggle in disguise. The `excludePackages` approach seems appealing if we consider DMS as providing a default package environment.

Before changing the patch, I’m trying to draw the boundary of that default environment. `matugen` seems like a strong candidate given its role in DMS theming, while things like calendar backends and networking backends seem more clearly user-selected capabilities.

Which of the current external dependencies do you think should be part of the default DMS package set?
