From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable filesystem tests that fail on ZFS systems
Date: Sun, 20 Sep 2026 10:20:20 +0000
Message-ID: <565182.r5260345998@nixpkgs.nixlore.dev>
In-Reply-To: <565182@nixpkgs.nixlore.dev>
References: <565182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565182#pullrequestreview-5260345998
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See the discussion at #542558, and in particular my comment at https://github.com/NixOS/nixpkgs/pull/542558#issuecomment-5025660268: disabling tests for all Nixpkgs users should be a last resort IMVHO, and needs comments justifying why better options aren't viable.

Before we merge this PR or something similar, I'd like us to:

* Work out whether this is something specific to the Nix build environment or something that affects all Git builds on ZFS.
* If it's not Nix-specific, report the problem upstream and include references to the upstream discussion in the comments disabling the tests.
* If it is Nix-specific, consider whether there's a better fix that resolves whatever is causing the test failure.

Test scripts have been written for a reason, so we shouldn't be disabling them without understanding what they're checking for and why they're failing.

Again, this is clearly not the approach that has been taken by Git packagers previously, so I'm open to being overruled by my co-maintainers.

Obviously this doesn't prevent anyone downstream of Nixpkgs who wants to disable these tests from doing so in an override / overlay if they want this change but don't want to put in the work required above. If this is relevant to them, they're clearly building Git themselves anyway, so there's no benefit to changing Nixpkgs' own packaging for everyone else too.

Overlay achieving that, in case it's useful to anyone: (untested, but if it doesn't work I'm pretty sure it's at least close to useful...)

```nix
final: prev:
let
  overrideGit = prevGit: prevGit.overrideAttrs (prevAttrs: {
    preInstallCheck = prevAttrs.preInstallCheck or "" + ''
      disable_test t0500-filesystem
      disable_test t7527-builtin-fsmonitor
    '';
  });
in
builtins.mapAttrs (_: overrideGit) {
  inherit (prev) gitMinimal git gitSVN gitFull
}
```
