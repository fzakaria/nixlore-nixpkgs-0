From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 05:42:23 +0000
Message-ID: <500215.rc2938276890@nixpkgs.nixlore.dev>
In-Reply-To: <500215.r3951402496@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.r3951402496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938276890
X-GitHub-Login: solonovamax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/0001-all-patches.patch b/pkgs/by-name/de/depthai-core/0001-all-patches.patch
> @@ -0,0 +1,525 @@
> [...]
> +--- a/src/utility/ObjectTrackerImpl.cpp
> ++++ b/src/utility/ObjectTrackerImpl.cpp
> +@@ -855,7 +855,7 @@ std::tuple<std::vector<Eigen::Matrix<int, 1, 2>>, std::vector<int>, std::vector<
> +     Eigen::MatrixXf inertia_X_ = inertia_X.replicate(1, X.cols());
> +     Eigen::MatrixXf diff_angle_cos = inertia_X_.array() * X.array() + inertia_Y_.array() * Y.array();
> +
> +-    diff_angle_cos = (diff_angle_cos.array().min(1).max(-1)).matrix();
> ++    diff_angle_cos = (diff_angle_cos.array().min(1.0f).max(-1.0f)).matrix();

I could be wrong, but I'm *pretty* sure that `1` and `-1` will compile just fine here, no?
