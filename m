From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Wed, 27 Aug 2025 18:56:19 +0000
Message-ID: <427145.c3229394192@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3229394192
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contributing.md says:

> Which changes cause mass rebuilds is not formally defined. In order to help the decision, CI automatically assigns [rebuild labels](https://github.com/NixOS/nixpkgs/labels?q=rebuild) to pull requests based on the number of packages they cause rebuilds for. As a rule of thumb, if the number of rebuilds is over 500, it can be considered a mass rebuild.

So I guess we should keep the number of rebuilds that are not covered by the haskell-updates job below 500. I would actually say that seems feasible at this point. Or rather the difference between haskell-updates and haskell-updates-next would be relatively small. I guess what we want is basically a toggle on the haskell-updates hydra job, where we build a small jobset during stabilisation and then a big jobset when we get ready to merge. One way to implement this would be to have two different release files configured for the same branch and always trigger the builds manually.
