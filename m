From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dhcpcd: enable polkit with systemd-resolved
Date: Mon, 30 Nov 2026 10:28:15 +0000
Message-ID: <569997.rc4737825868@nixpkgs.nixlore.dev>
In-Reply-To: <569997.patch.1e639b18547f@nixpkgs.nixlore.dev>
References: <569997@nixpkgs.nixlore.dev> <569997.patch.1e639b18547f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569997#discussion_r4737825868
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix

So turns out this option also requires `polkit` enabled to work. It basically runs `hostnamectl set-hostname` as the `dhcpcd` user, allowed by the rule further down. So probably a good idea to change this to:


```suggestion
      default = config.security.polkit.enable;
      defaultText = lib.literalExpression "config.security.polkit.enable";
```

and ideally also add this assertion:

```nix
assertions = [
  {
    assertion = cfg.setHostname -> config.security.polkit.enable;
    message = "networking.dhcpcd.setHostname requires security.polkit.enable: hostnamed only accepts the dhcpcd user through polkit.";
  }
];
```

Nothing changes in practice (without polkit the hostname was never set), the assertion only fires when someone explicitly enables setHostname without polkit, and with this PR it follows resolved automatically.
