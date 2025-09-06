From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-lint-jazzy: init at 0.17.3-1
Date: Sat, 06 Sep 2025 21:37:24 +0000
Message-ID: <439986.c3263235441@nixpkgs.nixlore.dev>
In-Reply-To: <439986@nixpkgs.nixlore.dev>
References: <439986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439986#issuecomment-3263235441
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any other packages that had a similar problem?
> 
> > you have to select a ROS distribution
> 
> Why did you select jazzy? How do we guarantee this will be compatible with other ROS packages in Nixpkgs?

I've selected the Jazzy Jalisco version because it's the most up-to-date ROS 2 LTS distribution. Jazzy Jalisco is supported until May 2029.  *Why am I telling you this twice?* Moving on to the next point: Through testing? ROS 2 is a large framework. Some parts are distribution independent, like colcon or some fundamental packages like rospkg. Other parts depend on the distribution, like this package. This package is a code linter. This means that it wouldn't break other ROS 2 distribution-specific packages if it's not used as a library itself. However, some tests that use this linter would break if the wrong version is used. This is annoying, but not the end of the world. It would be very important for me and other ROS 2 developers to use the right ROS 2 distribution version of this linter if other ROS 2 distribution-specific packages use it. This would be great.
