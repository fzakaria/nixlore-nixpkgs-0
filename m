From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Wed, 02 Sep 2026 16:45:42 +0000
Message-ID: <550580.r5092272327@nixpkgs.nixlore.dev>
In-Reply-To: <550580@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#pullrequestreview-5092272327
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologise for not re-reviewing this sooner, I have been busy with other commitments. I am a bit conflicted regarding `invalidFunctionNames`. On one hand, it's great to have assertions that catch user error. On the other, we're duplicating data from upstream. The idea solution here is if we can fail a build if the functions are invalid in any way, similarly to how the udev rules check is performed. Does fish have any way to validate its own configuration files? If so, we can run that validation in a build that is a dependency of the toplevel.
