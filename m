From: "cowpride" <cowpride@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SoftEther: Services cannot start
Date: Sun, 01 Feb 2026 12:45:18 +0000
Message-ID: <485922.c3830997950@nixpkgs.nixlore.dev>
In-Reply-To: <485922@nixpkgs.nixlore.dev>
References: <485922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485922#issuecomment-3830997950
X-GitHub-Login: cowpride
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done a couple of tests and I think the issue is that the the servers are executed from the package repository as opposed to the localDir.

Interestingly enough the Scripts soft-link the binary from the package repository to the localDir but then the systemd script executes them from the package repository.

The fix should be pretty straightforward (but I don´t know how to create a development environment on NixOS for changing the packages, test them and send the patch), all the ExecStart/ExecStop should be modified this way
```
            ExecStart = "${package}/bin/vpnserver start";
            ExecStop = "${package}/bin/vpnserver stop";
```
To
```
            ExecStart = "${cfg.dataDir}/vpnserver/vpnserver start";
            ExecStop = "${cfg.dataDir}/vpnserver/vpnserver stop";
```

The same for VPN Client and VPN Bridge.
I tested by manually executing the `ExecStartPre` and running the modified version of `ExecStart` as root and the system worked perfectly

@rick68 What do think?
