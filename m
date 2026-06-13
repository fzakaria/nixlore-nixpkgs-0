From: "Onuphrius" <Onuphrius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark: doesn't allow capturing enp3s0 packets
Date: Sat, 13 Jun 2026 18:43:55 +0000
Message-ID: <530923.c4699442517@nixpkgs.nixlore.dev>
In-Reply-To: <530923@nixpkgs.nixlore.dev>
References: <530923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530923#issuecomment-4699442517
X-GitHub-Login: Onuphrius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user group should be changed after you relogged.

You can use the package option like that:
```
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
    dumpcap.enable = true;
    usbmon.enable = true;
  };

```
Then you dont need to use environment.systemPackages.
