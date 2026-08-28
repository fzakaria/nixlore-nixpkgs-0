From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: cleanup junit.xml creation
Date: Fri, 28 Aug 2026 18:39:38 +0000
Message-ID: <556413.rc3883128618@nixpkgs.nixlore.dev>
In-Reply-To: <556413.patch.ab5f84574b3e@nixpkgs.nixlore.dev>
References: <556413@nixpkgs.nixlore.dev> <556413.patch.ab5f84574b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556413#discussion_r3883128618
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/junit.nix b/nixos/tests/nixos-test-driver/junit.nix
> @@ -0,0 +1,25 @@
> +# This tests the generation of junit files via the test driver.

The test in this state doesn't seem very useful to me as it'd essentially pass as long as the driver accepts a `--junit` flag.

Can we at least wrap this in some `runCommand` that invokes a small script making assertions against the junit.xml in $out of this test?
