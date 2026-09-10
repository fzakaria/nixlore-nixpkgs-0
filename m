From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks: 0.3.1 -> 26.08
Date: Thu, 10 Sep 2026 09:07:48 +0000
Message-ID: <556173.c5616066029@nixpkgs.nixlore.dev>
In-Reply-To: <556173@nixpkgs.nixlore.dev>
References: <556173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556173#issuecomment-5616066029
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the best choice here would be to add a new package gomuks-terminal, following a similar pattern to how we did gomuks web (inherits directly from the gomuks web src). so that legacy gomuks can be later dropped

Agreed. I don't know if that is possible, given the upstream repo, but can we compile the backend for `gomuks-backend` only, and have the `gomuks-<frontend>` packages only compile their respective frontend? This would decrease the load on Hydra (although gomuks isn't that hard of a package to compile) and decrease the space in users' Nix stores, since it would contain the backend for every frontend, while that is not used (since they need the `gomuks-backend` package specifically if they want to run the backend on that machine).
Close this PR?
