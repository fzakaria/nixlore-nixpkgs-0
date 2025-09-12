From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-lint-jazzy: init at 0.17.3-1
Date: Fri, 12 Sep 2025 09:22:37 +0000
Message-ID: <439986.c3284473896@nixpkgs.nixlore.dev>
In-Reply-To: <439986@nixpkgs.nixlore.dev>
References: <439986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439986#issuecomment-3284473896
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Guelakais What's the goal here? Are you trying to add the whole ROS to nixpkgs? If yes, this would be quite difficult and I'd discourage from doing that.
> 
> It's quite some effort to make everything from ROS build against `nixos-unstable` in `nix-ros-overlay`. ROS often relies on vendoring specific versions of libraries and maintaining this properly in nixpkgs would be difficult. Also keeping everything up-to-date and compilable would be a nightmare. Most of the ROS packages are made to build against years old Ubuntu and their authors do not often care about supporting newer systems. In nix-ros-overlay, we use pinned nixpkgs version and advance it only from time to time, because otherwise, there would always be many broken packages.
> 
> It would make sense for nixpkgs to contain basic tools like `colcon`, `ament` etc., which are to some extent useful also outside of ROS. I see that you have already added some of them, great! I'd just have one version of each such package in nixpkgs. In case of Python packages, it could be the same version as on PyPI. If PyPI users can live with just one version, nixpkgs users too, no? These core packages are usually well maintained upstream and compatible with fast moving distros (but if I recall correctly, the latest version of colcon in an exception and is not compatible with nixpkgs-unstable :-) ).
> 
> When I look at your [ROS 2 Github project](https://github.com/orgs/NixOS/projects/97), I see that some packages have the `jazzy` suffix, but some (like `gz-*`) don't. That would not work, because `gz-*` packages also use different version for each ROS distro. See for example versions of [gz_cmake_vendor](https://index.ros.org/?pkgs=gz_cmake_vendor).

There were many positive aspects, but also a lot of – how should I put it? – superstition? To pick out two things: You correctly recognised that colcon can be built without ros. `gz-*` packages can do that too. Only a small part of them are dependent on ros2, and even then only if you build the special ros2 version of gazebo. Gazebo itself is completely viable and independent of the ros ecosystem. Accordingly, I will simply continue as before. You don't need ros for colcon or Gazebo to work, so I won't be dissuaded from this approach. On the subject of `PYPI`. I am referring here to the official documentation, which recommends the following:
> We recommend [nix-init](https://github.com/nix-community/nix-init) for creating new python packages within nixpkgs, as it already prefetches the source, parses dependencies for common formats and prefills most things in meta. When using the tool, pull from the original source repository instead of PyPI, if possible.
[from the official nixpkgs documentation](https://nixos.org/manual/nixpkgs/stable/)

Accordingly, I don't understand what your problem is with me not using `fetchPypi` in my package declarations. I find the code much cleaner this way and will simply continue to do so. Additionally, It is simply not true that Colcon cannot currently be built. I built it five minutes ago from nixpkgs and it ran flawlessly.
