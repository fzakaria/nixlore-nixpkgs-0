From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-lint-jazzy: init at 0.17.3-1
Date: Fri, 12 Sep 2025 12:27:58 +0000
Message-ID: <439986.c3285096231@nixpkgs.nixlore.dev>
In-Reply-To: <439986@nixpkgs.nixlore.dev>
References: <439986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439986#issuecomment-3285096231
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We seem to agree. You don't want to put full ROS to nixpkgs. That's fine. I was warning against trying to include the whole ROS ecosystem.

> Accordingly, I don't understand what your problem is with me not using `fetchPypi` in my package declarations. I find the code much cleaner this way and will simply continue to do so.

I have nothing against `fetchPypi`, but here, you're calling `fetchFromGitHub` from the ROS release repo, which is different from original source repo. The code in both repos is the same, but commit history is different and development does not happen in the release repo. What is the reason that you target the release repo instead of the source code one?

> Additionally, It is simply not true that Colcon cannot currently be built. I built it five minutes ago from nixpkgs and it ran flawlessly.

That was not the main point. But anyway, I referred to https://github.com/colcon/colcon-core/pull/699, which means, that currently, you cannot build colcon-core 0.20 against nixpkgs-unstable. I've just tried it and the result is:

       > Checking runtime dependencies for colcon_core-0.20.0-py3-none-any.whl
       >   - setuptools<80,>=30.3.0 not satisfied by version 80.9.0.post0

I didn't check, but maybe `colcon build --symlink-install` is currently broken even in the 0.19.0 version in nixpkgs. My point was that the more of ROS you will include the more problems like this will need to be solved.

But I don't want to discourage you from doing good work. I just agree with @dotlambda that adding `-jazzy` suffix to package names is a bit non-systematic. Introducing `rosPackages.jazzy` package set is a better approach, which is exactly what we're doing in `nix-ros-overlay`.
