From: "iamtoaster" <iamtoaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clash-verge: TUN is blocked by nftables by default
Date: Thu, 08 Jan 2026 10:24:44 +0000
Message-ID: <477636.c3723204201@nixpkgs.nixlore.dev>
In-Reply-To: <477636@nixpkgs.nixlore.dev>
References: <477636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477636#issuecomment-3723204201
X-GitHub-Login: iamtoaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I compiled all settings set in my configuration related to firewall and clash verge that I found:
```
programs.clash-verge = {
  enable = true;
  serviceMode = true;
  tunMode = true;
  autoStart = true;
};

networking.firewall.enable = true;
networking.nftables.enable = true;

services.printing = {
  enable = true;
  # --snip-- 
  openFirewall = true;
};

services.avahi = {
  enable = true;
  # --snip--
  openFirewall = true;
};

programs.steam = {
  enable = true;
  remotePlay.openFirewall = true;
  dedicatedServer.openFirewall = true; 
};

networking.firewall = {
  allowedTCPPorts = [ 8090 ];
  allowedUDPPorts = [ 8090 ];
  trustedInterfaces = [ "virbr0" "Mihomo" ];
  extraReversePathFilterRules = ''iifname { "Mihomo" } accept comment "trusted interfaces"'';
};
```

And here is the nftables ruleset that results from this: https://0x0.st/PHww.h191Onfw

Removing Mihimo from trusted interfaces or removing the extraReversePathFilterRules will cause ntftables to block connection.
