From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Sat, 24 Oct 2026 23:01:54 +0000
Message-ID: <551532.c6390639997@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-6390639997
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR is ready for review now. I have tested everything locally including the Stealth and Smart options, and I have fixed the split tunneling issue. I cannot run a nixpkgs-review using the GitHub actions one as it builds everything from source and takes ages, since this targets staging now, but everything works fine.

The new module addition is practically essential to give the user a more minimal experience, otherwise they would need to play around with adding plugins to network manager and setting up a whole daemon on their own, examples below:

```nix
{
  programs.proton-vpn = {
    gui.enable = true;
    cli.enable = true; # Optional: also install the CLI.

    # Both default to true when the GUI is enabled.
    protonProtocols.enable = true; # Stealth and Smart Protocol.
    splitTunneling.enable = true; # Privileged eBPF-based daemon.
  };
}
```

CLI only:

```nix
{
  programs.proton-vpn.cli.enable = true;
}
```

I will open a NixOS Wiki page for this after so that this is clearer for people who need to install the app.
