From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epsonscan2: can't scan over WiFi
Date: Fri, 03 Jul 2026 07:16:45 +0000
Message-ID: <537459.c4873709784@nixpkgs.nixlore.dev>
In-Reply-To: <537459@nixpkgs.nixlore.dev>
References: <537459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537459#issuecomment-4873709784
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this with my Epson WS-580W scanner.

But I managed to get scanning with Simple Scan to work via Wifi with my Epson WS-580W scanner like this, after **enabling WSD on the device** in the network/admin settings:

```nix
{
  # to help detecting network printers
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true; # for a WiFi printer/scanner
  };
  hardware.sane = {
    enable = true;
    extraBackends = with pkgs; [ sane-airscan ]; # wifi scanning
    disabledDefaultBackends = [ "epsonds" ]; # disable old driver?
  };
}
```

Doesn't solve the epsonscan2 problem here, but if all you want is use your scanner, this might help.
