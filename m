From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add release note that attr name now needs to be used
Date: Wed, 17 Jun 2026 00:23:53 +0000
Message-ID: <532265.c4724790189@nixpkgs.nixlore.dev>
In-Reply-To: <532265@nixpkgs.nixlore.dev>
References: <532265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532265#issuecomment-4724790189
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe that's the PR you mean: #511859

No, that doesn't look like what I mean. Maybe my breaking change note is unclear, so just for cross-checking:

What I mean is that when having a test where `networking.hostName` differs from the "attr" name of the machine, then the testScript could access this machine (in both excluding the legacy `machine`):
- only by its `networking.hostName` before upgrading to 26.05
  - (probably because `system.name` defaults to `networking.hostName`)
- but only its "attr" name after upgrading to 26.05

Flake for reproduction
To have a technical description, which demonstrates this change behavior:
```nix
{
  description = "Flake with two nixpkgs inputs and four runNixOSTest checks";

  inputs = {
    nixpkgs-old.url = "github:NixOS/nixpkgs/release-25.11";
    nixpkgs-new.url = "github:NixOS/nixpkgs/release-26.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs-old, nixpkgs-new, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs-old = import nixpkgs-old { inherit system; };
        pkgs-new = import nixpkgs-new { inherit system; };

        mk = pkgs: name: script: pkgs.testers.runNixOSTest {
          inherit name;
          testScript = ''
            ${script}.booted
          '';
          nodes.foo = {
            config.networking.hostName = "bar";
          };
        };
      in
      {
        checks = {
          old-call_attr = mk pkgs-old "old-call_attr" "foo";
          old-call_hostname = mk pkgs-old "old-call_hostname" "bar";
          new-call_attr = mk pkgs-new "new-call_attr" "foo";
          new-call_hostname = mk pkgs-new "new-call_hostname" "bar";
        };
      }
    );
}
```
`old-call_attr` fails while `old-call_hostname` succeeds. But `new-call_attr` succeeds while `new-call_hostname` fails.
```sh
for name in {old,new}-call_{attr,hostname}; do
  echo "=== $name"
  nix build --no-link .#checks.x86_64-linux.$name && echo succeeds
done
```
I.e. the output of that script is:
```
=== old-call_attr
error: Cannot build '/nix/store/mcp43nwki947fi4pk7kdy21536i5sdj4-nixos-test-driver-old-call_attr.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/knd61f6w8jqd9v1bm2xs0fqw0z7i24yl-nixos-test-driver-old-call_attr
       Last 6 log lines:
       > Running type check (enable/disable: config.skipTypeCheck)
       > See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
       > testScriptWithTypes:60: error: Name "foo" is not defined  [name-defined]
       >     foo.booted
       >     ^~~
       > Found 1 error in 1 file (checked 1 source file)
       For full logs, run:
         nix log /nix/store/mcp43nwki947fi4pk7kdy21536i5sdj4-nixos-test-driver-old-call_attr.drv
error: Cannot build '/nix/store/ar30xn96n9pvc4cxndz9v3k66gmd7p6c-vm-test-run-old-call_attr.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/akxhl22yfwqv4p599w9arjv0k8i4i4rn-vm-test-run-old-call_attr
=== old-call_hostname
succeeds
=== new-call_attr
succeeds
=== new-call_hostname
error: Cannot build '/nix/store/5w7aqxkrhf5id7v2fxrwazcnlf3k64z5-nixos-test-driver-new-call_hostname.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/sv0wf55ybaps0icz6sffra6ia8ybk7m4-nixos-test-driver-new-call_hostname
       Last 10 log lines:
       > Running type check (enable/disable: config.skipTypeCheck)
       > See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
       > error[unresolved-reference]: Name `bar` used when not defined 1/1 files
       >    --> testScriptWithTypes:136:1
       >     |
       > 136 | bar.booted
       >     | ^^^
       >     |
       >
       > Found 1 diagnostic
       For full logs, run:
         nix log /nix/store/5w7aqxkrhf5id7v2fxrwazcnlf3k64z5-nixos-test-driver-new-call_hostname.drv
error: Cannot build '/nix/store/9k6wafpydn0w5zbddvgfhw2j0793x4nz-vm-test-run-new-call_hostname.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6x8rb93iiqm9ngfk30gcj5pf6d0k3ic6-vm-test-run-new-call_hostname
```
> Just a minor nitpick, but there is already a big bullet point about the (numerous) test driver changes that went into this release. Can you please put your bullet point near that?

That I can of course do :+1:
