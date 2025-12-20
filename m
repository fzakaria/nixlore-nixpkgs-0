From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: 25.11 database migration race condition
Date: Sat, 20 Dec 2025 04:20:59 +0000
Message-ID: <465573.c3677360659@nixpkgs.nixlore.dev>
In-Reply-To: <465573@nixpkgs.nixlore.dev>
References: <465573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465573#issuecomment-3677360659
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so at this point I’ve opened a few pull requests that are related to making sure that upgrading from NixOS 25.05 with Syncthing version 1.x to NixOS 25.11 with Syncthing version 2.x goes smoothly. Here are the pull requests that I have created:

- #472564. This pull request updates the version of Syncthing that ships with NixOS 25.05 from 1.29.5 to 1.30.0. Syncthing version 1.30.0 is the last version of Syncthing 1.x. It’s probably not a big deal, but I would assume that upgrading from the latest version of Syncthing 1.x to Syncthing 2.x is more well supported by the Syncthing project than upgrading from an older version of Syncthing 1.x to Syncthing 2.x. In other words, I would assume that there’s a lower chance of migration problems if you’re going from version 1.30.0 to 2.0.10 than if you were going from version 1.29.5 to version 2.0.10, and I would assume that you would get better support from the Syncthing community in that situation.

- #472467. This pull request fixes the version of the `nixosTests.syncthing-many-devices` test that’s in the `release-25.11` branch. I want that test to work in the `release-25.11` branch so that that test can be used when backporting the fix for the database migration race condition from the `master` branch into the `release-25.11` branch. Having more working tests is better for quality control.

- #472606. This pull request fixes the database migration race condition in the `master` branch. If it gets merged into the `master` branch, then I’ll be able to backport it to the `release-25.11` branch so that this problem is fixed for NixOS 25.11.

If you would like to help make sure that upgrading from NixOS 25.05 with Syncthing version 1.x to NixOS 25.11 with Syncthing version 2.x goes smoothly for everyone, then please review the two pull requests on that list that are still open. (One of the pull requests on that list got merged while I was writing this 🎉)
