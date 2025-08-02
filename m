From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/borgmatic: Missing support for ZFS hooks
Date: Sat, 02 Aug 2025 18:31:12 +0000
Message-ID: <430233.c3146658816@nixpkgs.nixlore.dev>
In-Reply-To: <430233@nixpkgs.nixlore.dev>
References: <430233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430233#issuecomment-3146658816
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a working configuration:

```
  systemd.services.borgmatic = {
    path = [ config.boot.zfs.package pkgs.util-linux ];
    serviceConfig = {
      NoNewPrivileges = false;
      PrivateDevices = false;
      CapabilityBoundingSet = [
        "CAP_SYS_ADMIN"
        "CAP_SYS_RAWIO"
        "CAP_DAC_OVERRIDE"
      ];
      ReadWritePaths= [ "/etc/zfs" ];
      # this next line is included in latest upstream, should become unnecessary
      SystemCallFilter = [ "@system-service" "@mount" ];
      LoadCredentialEncrypted = "";
    };
  };
```

PR incoming.
