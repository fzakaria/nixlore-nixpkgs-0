From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlogi: 0.6.25 -> 0.9.0
Date: Mon, 09 Nov 2026 22:10:38 +0000
Message-ID: <583471.c6752810640@nixpkgs.nixlore.dev>
In-Reply-To: <583471@nixpkgs.nixlore.dev>
References: <583471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583471#issuecomment-6752810640
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the whole diff that needs to be added/changed:

```nix
  # Hook tests create CoreGraphics events; activity tests subscribe to powerd.
  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
    (allow mach-lookup
      (global-name "com.apple.windowserver.active")
      (global-name "com.apple.PowerManagement.control"))
  '';

  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    # Dual-stack QUIC handshakes time out on Darwin CI.
    "--skip=an_ipv6_wildcard_endpoint_takes_ipv4_and_ipv6_peers"
  ];
```

This adds the sandboxProfile with perms needed for the sandbox for the tests to pass and changes the comment on the skipped test to better match the cause of it.

This should allow the latest failing tests which had issues with coregraphics not rendering.
