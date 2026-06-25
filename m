From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Thu, 25 Jun 2026 19:18:31 +0000
Message-ID: <532943.c4803370914@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4803370914
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If it turns out these programs are using deprecated features at runtime, then those packages should be marked as broken in this PR.
> 
> Regarding the status of the packages, is broken is really appropriate ? For both of these, mlflow is used as opt-in. And even when mlflow is used, the core of the issue is specifically when codebases hardcode or force a filesystem-based mlflow tracking URI (or prefix the tracking URI with file:). 

`meta.broken` is a bit of a hand grenade as it will block building a package and all of its dependents. (It's also overused, in my experience, especially in regards to Darwin.)

In this case, if someone else builds code using `python3Packages.mlflow` and the deprecated feature, they will get a detailed error message with a fix. That's good enough for us to get away with just disabling tests. 

> I've updated the failing test to what was requested. What do you think of the package status ? I didn't modify them, yet the "deprecated" status for torchtune seems appropriate because it indeed isn't maintained any more since july 2025.

As a rule of thumb, unmaintained for over a year *and* has a suitable replacement (or is a niche package) *and* dropping it has a small blast radius is a signal it could be dropped. 

I deeply appreciate that you dove into the codebase and documented what you found.
