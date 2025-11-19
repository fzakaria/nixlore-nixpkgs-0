From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firehol: Add ipsetSupport option to enable update-ipsets and ipset dependency
Date: Wed, 19 Nov 2025 05:27:27 +0000
Message-ID: <463089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463089
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the `firehol` package hard-disables `update-ipsets` and removes `ipset` dependency for iptables-nft compatibility. I propose adding an `ipsetSupport` option to make this configurable.

### Proposed Implementation:

```nix
{ stdenv,
  lib,
  fetchFromGitHub,
  autoconf,
  automake,
  curl,
  iprange,
  iproute2,
  iptables,
  iputils,
  kmod,
  net-tools,
  procps,
  tcpdump,
  traceroute,
  util-linux,
  whois,
  ipset,  # ← opt dependency

  # If true, just install FireQOS without FireHOL
  onlyQOS ? false,

  # New option: enable ipset support for update-ipsets
  ipsetSupport ? false
}:

# snip ...
  buildInputs = [
    curl
    iprange
    iproute2
    iptables
    iputils
    kmod
    net-tools
    procps
    tcpdump
   traceroute
   util-linux
   whois
  ] ++ lib.optional ipsetSupport ipset;

  configureFlags = [
    "--localstatedir=/var"
    "--disable-doc"
    "--disable-man"
  ] ++ lib.optional (!ipsetSupport) "--disable-update-ipsets";

# snip ...
  # ... rest of the existing derivation ...
}
```

### Usage Examples:

```nix
# Enable ipset support
firehol.override { ipsetSupport = true; }

# Or in configuration.nix
environment.systemPackages = [
  (pkgs.firehol.override { ipsetSupport = true; })
];
```

### Benefits:

1. **Backward Compatibility**: Default behavior remains unchanged (`ipsetSupport = false`)
2. **User Choice**: Users who need `update-ipsets` can enable it explicitly
3. **Clean Separation**: ipset becomes an optional dependency only when needed
4. **Maintains iptables-nft Compatibility**: Default configuration works with nftables

### Use Case:

I'm working on IP blocklist management and need the `update-ipsets` utility which requires ipset. The current package disables this functionality entirely.

This change would maintain backward compatibility (default behavior unchanged) while providing flexibility for users who need ipset functionality.

## Request for Maintainer Feedback

Hi @oxzi, as the maintainer of the `firehol` package, could you please take a look at this proposal?

Also CCing contributors familiar with this package:
- @wolfgangwalther - recently worked on firehol updates
- @r-ryantm - updated firehol to version 3.1.8

I'd appreciate your feedback on adding an optional `ipsetSupport` parameter to enable the `update-ipsets` functionality for users who need it, while maintaining the current default behavior for `iptables-nft` compatibility.

Thank you for your time and consideration!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463089
