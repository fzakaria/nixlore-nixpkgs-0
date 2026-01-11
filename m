From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalonia: fix build failure
Date: Sun, 11 Jan 2026 20:14:22 +0000
Message-ID: <479115.c3735669597@nixpkgs.nixlore.dev>
In-Reply-To: <479115@nixpkgs.nixlore.dev>
References: <479115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479115#issuecomment-3735669597
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any upstreaming plans?

Unfortunately this is a nixpkgs specific problem.  They enabled hardlinking upstream, but `linkNuGetPackagesAndSources` uses a deep tree of symlinks in $NUGET_PACKAGES, so it ends up hardlinking to a symlink, which then can't be overwritten like a hardlink to a file...

I have a couple of ideas for improving this, but nothing I could put together quickly.  `linkNuGetPackagesAndSources` is there to work around other package problems, which will come back if it's removed, and changing how it works may have consequences in other packages.

I think my best idea is to remove `linkNuGetPackagesAndSources` and link only the problematic packages into $NUGET_PACKAGES.  That would be at least `ApiCompat.Tool` and the other similar tools. 

Edit: also worth noting that all of these linking hacks are to deal with packages that don't properly handle being installed in $NUGET_FALLBACK_PACKAGES.
