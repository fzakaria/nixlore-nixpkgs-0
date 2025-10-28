From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glance: fix "invalid user 'glance'" error
Date: Tue, 28 Oct 2025 12:55:30 +0000
Message-ID: <456164.c3456345197@nixpkgs.nixlore.dev>
In-Reply-To: <456164@nixpkgs.nixlore.dev>
References: <456164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456164#issuecomment-3456345197
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave another try to https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2907689320 (previously when I tried it in a VM, it wasn't so promising, see https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2907759092).
This time I tested it on a bare metal RPI5 that is using many more NixOS modules: I updated nixpkgs from 544961dfcce86422ba200ed9a0b00dd4b1486ec5 to 6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce which triggers 45 service restarts in the activation phase, this makes the issue much more reproducible than on my VM.

Here are some results on after switching from the old nixpkgs revision to the new one with some extra configuration added to it, and how it affects the manifestation of the issue (by failed I mean I saw the "invalid user 'glance'" error after the second switch-to-configuration):
```nix
{
  systemd.services.glance = {
    # failed for 10/10 attempts
    # no extra options, just what is in nixpkgs currently

    # failed for 0/20 attempts, this seems to be reliably enough with minimal code change
    after = [ "nss-user-lookup.target" ];
    requires = [ "nss-user-lookup.target" ];

    # failed for 2/3 attempts
    after = [ "nss-user-lookup.target" ];

    # failed for 2/8 attempts
    requires = [ "nss-user-lookup.target" ];

    # failed for 0/5 attempts, this is what I started testing with initially
    # this could be more reliably but I'd like to not add many unnecessary targets/services
    after = [
      "nss-user-lookup.target"
      "network.target"
      "nscd.service"
      "systemd-tmpfiles-setup-dev-early.service"
      "systemd-tmpfiles-setup-dev.service"
      "systemd-tmpfiles-setup.service"
    ];
    requires = [
      "nss-user-lookup.target"
      "network.target"
      "nscd.service"
      "systemd-tmpfiles-setup-dev-early.service"
      "systemd-tmpfiles-setup-dev.service"
      "systemd-tmpfiles-setup.service"
    ];
  };
}
```
