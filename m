From: "mrshmllow" <mrshmllow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu: Respect virtualisation.diskSize with useBootLoader
Date: Sun, 26 Oct 2025 09:19:01 +0000
Message-ID: <449945.c3448251440@nixpkgs.nixlore.dev>
In-Reply-To: <449945@nixpkgs.nixlore.dev>
References: <449945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449945#issuecomment-3448251440
X-GitHub-Login: mrshmllow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a simple configuration of

```nix
virtualisation = {
    useBootLoader = true;

    diskSize = 25 * 1024;
};
```

the VM does not appear to have a disk any larger than 3GB

```
# df -h
Filesystem                Size  Used Avail Use% Mounted on
/dev/disk/by-label/nixos  1.5G  1.1G  331M  77% /
```

(however, the logs state `26843545600` bytes). so autoResize is certainly needed and should probably be mentioned somewhere in the option doc
