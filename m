From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apx: fails to start, "One or more core components are not available."
Date: Fri, 26 Sep 2025 11:49:58 +0000
Message-ID: <445912.c3338301793@nixpkgs.nixlore.dev>
In-Reply-To: <445912@nixpkgs.nixlore.dev>
References: <445912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445912#issuecomment-3338301793
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to provide a working minimal configuration so that you can immediately start a container by entering the following?
```
nix-shell -p apx
apx subsystem new ...
apx ... enter
```

Here is the official way to [install apx](https://apx.vanillaos.org/install).
In the [official install script](https://apx.vanillaos.org/install.sh), the [default configuration](https://github.com/Vanilla-OS/vanilla-apx-configs/archive/refs/heads/main.zip) is installed automatically. If someone wants to make adjustments, they can add them to the default configuration.
For example, nobody would change the way the apt package manager works.
If someone runs ```apx test install vim``` on a system with the apt package manager, the call should always result in ```apt install vim```.
And if this behavior ever changes, updating the official configuration would be the better approach.

What do you think?
