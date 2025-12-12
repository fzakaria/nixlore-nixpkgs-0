From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: other than ubuntu container, all other containers will fail to start when told to utilise nvidia-container-toolkit, and nvidia prime offload does not work in "working" ubuntu container distrobox
Date: Fri, 12 Dec 2025 15:17:55 +0000
Message-ID: <470157.c3646962490@nixpkgs.nixlore.dev>
In-Reply-To: <470157@nixpkgs.nixlore.dev>
References: <470157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470157#issuecomment-3646962490
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report. What are the commands that you expect to be present in the container? We have `hardware.nvidia-container-toolkit.mount-nvidia-executables`, but that certainly does not install `nvidia-settings`, for example.

It would be great to have a list of what are the commands that you expect and see if we can improve `hardware.nvidia-container-toolkit.mount-nvidia-executables` or add other attribute to NixOS to have them.

> 📦[ryann@ubuntu ryann]> prime-offload vkcube
/usr/bin/prime-supported: 38: cannot create /var/log/prime-supported.log: Permission denied
/usr/sbin/prime-offload: 29: cannot create /var/log/prime-offload.log: Permission denied

Cannot comment much on this one. I have not used `prime-offload` as I only have headless NixOS machines.
