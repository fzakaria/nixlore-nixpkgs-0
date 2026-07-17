From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix reload/readiness bugs and add compliance coverage
Date: Fri, 17 Jul 2026 17:47:21 +0000
Message-ID: <540857.rc3605097184@nixpkgs.nixlore.dev>
In-Reply-To: <540857.patch.ae9994806ca9@nixpkgs.nixlore.dev>
References: <540857@nixpkgs.nixlore.dev> <540857.patch.ae9994806ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540857#discussion_r3605097184
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -758,6 +758,7 @@ An attribute set of derivations which perform the tests during their build.
>    - Output attribute `config` is the resulting evaluated services attrset (e.g., the value of the `system.services` option in NixOS).
>      This attribute must be available even if `checkDrv` would fail.
>    - Output attribute `checkDrv` is a representative derivation whose existence and buildability prove the eval is sound (e.g., `system.build.toplevel` in NixOS, but could perhaps be more specific in the case of another process manager integration).
> +  - The generic tester only reads `config` and `checkDrv`. An integration may return additional attributes for its own integration-specific eval checks (e.g., the NixOS invocation also returns `systemdUnits`, the resolved host `systemd.services`, to assert systemd-only attributes such as `serviceConfig.Type`). Such extra attributes are optional and non-systemd integrations need not provide them.

Where do they show up?
I've browsed through `nixosTests.system-services-compliance.*` a bit, but didn't see it.
