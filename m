From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: switch fails in emergency mode or nixos-enter chroot
Date: Wed, 21 Jan 2026 13:11:26 +0000
Message-ID: <482080.c3778069659@nixpkgs.nixlore.dev>
In-Reply-To: <482080@nixpkgs.nixlore.dev>
References: <482080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482080#issuecomment-3778069659
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the UX, `nixos-rebuild switch` can first check if it is running on a live NixOS system with all requirements and only then continue. Otherwise show error message, which can include that `boot` should be used in chroot. Don't even try to do things when it's clear that they will fail.

I didn't say it can't, it is just that `switch-to-configuration` is the better place to add those checks. Otherwise if those checks change in the future, it means we need to remember to update both `nixos-rebuild` and `switch-to-configuration` instead of just changing the latter.
