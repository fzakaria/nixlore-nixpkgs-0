From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add package version tests to integration tests
Date: Wed, 17 Sep 2025 10:02:34 +0000
Message-ID: <443216.rc2354984984@nixpkgs.nixlore.dev>
In-Reply-To: <443216.patch.2b80bf0b34a2@nixpkgs.nixlore.dev>
References: <443216@nixpkgs.nixlore.dev> <443216.patch.2b80bf0b34a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443216#discussion_r2354984984
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -108,6 +108,14 @@
>        # Will not succeed unless ConditionFirstBoot=yes
>        machine.wait_for_unit("first-boot-complete.target")
>  
> +      machine.wait_until_succeeds(

```suggestion
      machine.succeeds(
```
This should probably be `succeeds`, or else the test will stall instead of fail if the version does not match.
