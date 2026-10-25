From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre: drop
Date: Sun, 25 Oct 2026 23:26:27 +0000
Message-ID: <578893.r5645869289@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893#pullrequestreview-5645869289
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is something seriously wrong with the transitive-broken file.

We have a the broken.yaml which contains packages which we can start to build, but their build fails. They get marked broken in the nix code and their hydra build disabled. And we have transitive-broken.yaml which contains packages for which already a dependency fails to build. They don’t get marked broken but they also get disabled on hydra.

This PR seems to add all broken packages also to transitive-broken packages. That technically doesn’t break anything, as you can see by hackage-packages.nix staying basically identical, but it is I think indicative of something going very wrong.

Either this commit somehow breaks our script or you used it wrongly.
