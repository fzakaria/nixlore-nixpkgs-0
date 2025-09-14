From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frr: frr daemon doesn't use the frr user
Date: Sun, 14 Sep 2025 18:31:31 +0000
Message-ID: <441325.c3289761241@nixpkgs.nixlore.dev>
In-Reply-To: <441325@nixpkgs.nixlore.dev>
References: <441325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441325#issuecomment-3289761241
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, seams like I never removed the overrides, which was the reason why this was working for me the whole time.

You don't need to use the root user, you can use the frr user:
```nix
{
  services.prometheus.exporters.frr = {
    # fix permissions to access tockets
    user = "frr";
    group = "frrvty";  
  };

  # fixup permission to access frr sockets
  systemd.services.prometheus-frr-exporter.serviceConfig.RestrictAddressFamilies = [ "AF_UNIX" ];
}
```
