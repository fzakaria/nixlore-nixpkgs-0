From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] miniflux: 2.2.12 -> 2.2.13
Date: Fri, 19 Sep 2025 17:13:12 +0000
Message-ID: <444381.c3313026415@nixpkgs.nixlore.dev>
In-Reply-To: <444381@nixpkgs.nixlore.dev>
References: <444381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444381#issuecomment-3313026415
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, because buildGoModules defaults to go 1.25 on unstable but 1.24 on stable.
The cause of the failing VM test is the overly agressive apparmor policy clashing with a newly introduced feature in go 1.25. Notably, the apparmor policy does not actually prevent running miniflux with apparmor. It just trips our VM test, which makes sense because it wants to communicate the policy needs updating and can't differenciate between a hard-failure preventing miniflux to run vs some non-critical cgroup auto-detection being blocked.
