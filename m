From: "Shringe" <Shringe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/traccar: Fails to start due to Read-only file system
Date: Wed, 10 Sep 2025 21:11:01 +0000
Message-ID: <437817.c3276565114@nixpkgs.nixlore.dev>
In-Reply-To: <437817@nixpkgs.nixlore.dev>
References: <437817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437817#issuecomment-3276565114
X-GitHub-Login: Shringe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to work around the issue for now with the following configuration. While NixOS was rebuilding I `sudo rm -rf`'ed both `/var/lib/private/traccar` and `/var/lib/traccar/*`.
```
# Unstable is currently broken and services.traccar.package does not exist for some reason
nixpkgs.overlays = [
  (self: super: {
    traccar = self.stable.traccar;
  })
];

systemd.services.traccar.serviceConfig.PrivateUsers = mkForce false;
```
