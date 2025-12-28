From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Separate new_feature_branch from latest tag
Date: Sun, 28 Dec 2025 18:52:34 +0000
Message-ID: <474802.c3694960036@nixpkgs.nixlore.dev>
In-Reply-To: <474802@nixpkgs.nixlore.dev>
References: <474802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474802#issuecomment-3694960036
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These overrides are based on this image from nvidia: https://docs.nvidia.com/datacenter/tesla/drivers/_images/driver-branches-overview.png
> 
> The problem is that without this override it will quite often be the case that the `latest` driver will not build on newer kernels, since the current 'production' driver is newer and supercedes it.
> 
> I personally prefer the current setup since it minimizes the number of unsupported driver/kernel versions if you don't specifically pin a driver version. But I'm personally not affected by the choice.

I think the `latest` tag that we have is actually `latest new feature branch`. 
Could we rename latest to `new_feature_branch` and then add a `latest` tag that overrides it to the highest version?

like:
```
 stable = if stdenv.hostPlatform.system == "i686-linux" then legacy_390 else production;
 latest = /* the highest version between either production or new_feature_branch */
```
