From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-lint-jazzy: init at 0.17.3-1
Date: Thu, 11 Sep 2025 15:52:21 +0000
Message-ID: <439986.c3281558676@nixpkgs.nixlore.dev>
In-Reply-To: <439986@nixpkgs.nixlore.dev>
References: <439986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439986#issuecomment-3281558676
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Guelakais What's the goal here? Are you trying to add the whole ROS to nixpkgs? If yes, this would be quite difficult and I'd discourage from doing that.

It's quite some effort to make everything from ROS build against `nixos-unstable` in `nix-ros-overlay`. ROS often relies on vendoring specific versions of libraries and maintaining this properly in nixpkgs would be difficult. Also keeping everything up-to-date and compilable would be a nightmare. Most of the ROS packages are made to build against years old Ubuntu and their authors do not often care about supporting newer systems. In nix-ros-overlay, we use pinned nixpkgs version and advance it only from time to time, because otherwise, there would always be many broken packages.

It would make sense for nixpkgs to contain basic tools like `colcon`, `ament` etc., which are to some extent useful also outside of ROS. I see that you have already added some of them, great! I'd just have one version of each such package in nixpkgs. In case of Python packages, it could be the same version as on PyPI. If PyPI users can live with just one version, nixpkgs users too, no?
These core packages are usually well maintained upstream and compatible with fast moving distros (but if I recall correctly, the latest version of colcon in an exception and is not compatible with nixpkgs-unstable :-) ).

When I look at your [ROS 2 Github project](https://github.com/orgs/NixOS/projects/97), I see that some packages have the `jazzy` suffix, but some (like `gz-*`) don't. That would not work, because `gz-*` packages also use different version for each ROS distro. See for example versions of [gz_cmake_vendor](https://index.ros.org/?pkgs=gz_cmake_vendor).

So I'd like to understand what's your envisioned target state.

I believe that it's easier to have ROS working first in the overlay than working directly in nixpkgs. BTW, I've got commit right to nix-ros-overlay recently, so its development should be faster now. The advantage of developing in the overlay is that if I change anything, our hydra builds all packages from all distros in few hours and I can iterate faster. If you want to help with the overlay, I can add hydra jobset for your fork too.
