From: "stgraber" <stgraber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] nixos: Drop scripted stage 1
Date: Mon, 02 Nov 2026 13:43:16 +0000
Message-ID: <573038.c6578696622@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038#issuecomment-6578696622
X-GitHub-Login: stgraber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens Looks like this has broken the NixOS unstable images on our end, test validation has failed and Nix images have not published for a little while because of that.

```

=> Testing: nixos/unstable/default/amd64 (container)
==> Fetching the image

Image imported with fingerprint: aa90a3d29e8e26b19a1de6286d50b7351ed9d546cc73f82d8a8bf5a7d2e2bd4f
==> Creating the instances
Creating test-image-UljFe6-priv
Creating test-image-UljFe6-unpriv
==> Starting the instances
==> Waiting for instances to start
┌──────────────────────────┬─────────┬───────────────────────┬────────────────────────────────────────────────┬───────────┬───────────┐
│           NAME           │  STATE  │         IPV4          │                      IPV6                      │   TYPE    │ SNAPSHOTS │
├──────────────────────────┼─────────┼───────────────────────┼────────────────────────────────────────────────┼───────────┼───────────┤
│ test-image-UljFe6-priv   │ RUNNING │ 10.174.119.228 (eth0) │ 2602:fc62:ffff:ffff:1266:6aff:fe28:a46c (eth0) │ CONTAINER │ 0         │
├──────────────────────────┼─────────┼───────────────────────┼────────────────────────────────────────────────┼───────────┼───────────┤
│ test-image-UljFe6-unpriv │ RUNNING │ 10.174.119.140 (eth0) │ 2602:fc62:ffff:ffff:1266:6aff:fe42:56d9 (eth0) │ CONTAINER │ 0         │
└──────────────────────────┴─────────┴───────────────────────┴────────────────────────────────────────────────┴───────────┴───────────┘
==> Performing network tests
===> FAIL: systemd clean: test-image-UljFe6-priv
===> DEBUG: systemd failed: test-image-UljFe6-priv
  UNIT                     LOAD   ACTIVE SUB    DESCRIPTION
● nix-channel-init.service loaded failed failed Initialize NixOS Channel

Legend: LOAD   → Reflects whether the unit definition was properly loaded.
        ACTIVE → The high-level unit activation state, i.e. generalization of SUB.
        SUB    → The low-level unit activation state, values depend on unit type.

1 loaded units listed.
===> WARN: systemd clean: SSH server present
===> PASS: IPv4 address: test-image-UljFe6-priv
===> PASS: IPv6 address: test-image-UljFe6-priv
===> PASS: DNS resolution: test-image-UljFe6-priv
===> FAIL: systemd clean: test-image-UljFe6-unpriv
===> DEBUG: systemd failed: test-image-UljFe6-unpriv
  UNIT                     LOAD   ACTIVE SUB    DESCRIPTION
● nix-channel-init.service loaded failed failed Initialize NixOS Channel

Legend: LOAD   → Reflects whether the unit definition was properly loaded.
        ACTIVE → The high-level unit activation state, i.e. generalization of SUB.
        SUB    → The low-level unit activation state, values depend on unit type.

1 loaded units listed.
===> WARN: systemd clean: SSH server present
===> PASS: IPv4 address: test-image-UljFe6-unpriv
===> PASS: IPv6 address: test-image-UljFe6-unpriv
===> PASS: DNS resolution: test-image-UljFe6-unpriv
==> Performing shutdown test
┌──────────────────────────┬─────────┬──────┬──────┬───────────┬───────────┐
│           NAME           │  STATE  │ IPV4 │ IPV6 │   TYPE    │ SNAPSHOTS │
├──────────────────────────┼─────────┼──────┼──────┼───────────┼───────────┤
│ test-image-UljFe6-priv   │ STOPPED │      │      │ CONTAINER │ 0         │
├──────────────────────────┼─────────┼──────┼──────┼───────────┼───────────┤
│ test-image-UljFe6-unpriv │ STOPPED │      │      │ CONTAINER │ 0         │
└──────────────────────────┴─────────┴──────┴──────┴───────────┴───────────┘
==> Test failed: nixos/unstable/default/amd64 (container)
```
