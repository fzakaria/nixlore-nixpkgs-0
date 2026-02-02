From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/howdy: incompatible with polkit-127
Date: Mon, 02 Feb 2026 12:18:33 +0000
Message-ID: <483867.c3834788677@nixpkgs.nixlore.dev>
In-Reply-To: <483867@nixpkgs.nixlore.dev>
References: <483867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483867#issuecomment-3834788677
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't need any special config for howdy before polkit-127, but polkit-127 just breaks it. For anyone who is looking for a solution, add these lines into your configuration.
> 
> systemd.services."polkit-agent-helper@".serviceConfig = {
>   DeviceAllow = "char-video4linux rw";
>   PrivateDevices = "no";
> };

This solution doesn't work on my device; I had to pin polkit to polkit 126 https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-3798662039
