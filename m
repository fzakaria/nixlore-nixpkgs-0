From: "TheSunCat" <TheSunCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iocaine: keeps failing somehow
Date: Thu, 01 Oct 2026 11:52:48 +0000
Message-ID: <564763.c5930731424@nixpkgs.nixlore.dev>
In-Reply-To: <564763@nixpkgs.nixlore.dev>
References: <564763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564763#issuecomment-5930731424
X-GitHub-Login: TheSunCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a chance this is related to enabling the firewall? I tried enabling it and got iocaine repeatedly failing to start, but with the following log:

```
iocaine[2674185]: Error: Address family not supported by protocol (os error 97)
systemd[1]: iocaine.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: iocaine.service: Failed with result 'exit-code'.
systemd[1]: Failed to start iocaine, the deadliest poison known to AI.
```

Disabling `settings.firewall.enable` allows it to run again (but my nginx gets quickly DDoS'd without this).
