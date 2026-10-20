From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: doesn't start after updating to `26.11.20261001`
Date: Tue, 20 Oct 2026 21:32:26 +0000
Message-ID: <575803.c6301962814@nixpkgs.nixlore.dev>
In-Reply-To: <575803@nixpkgs.nixlore.dev>
References: <575803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575803#issuecomment-6301962814
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. I was trying to downgrade nvidia drivers, but the problem is actually with the amd gpu...
>         Downgrading `mesa` with the following did actually fix the problem!
>         oldpkgs.url = "github:NixOS/nixpkgs/20b1ddd1aa5ace70c9468305030aa4f9ef79671b";
>         # ...
>             
>               
>             
>         
>               
>             
>         
>             
>           
>         hardware.graphics.package = oldpkgs.mesa;
>         hardware.graphics.package32 = oldpkgs.pkgsi686Linux.mesa;
>             
>               
>             
>         
>               
>             
>         
>             
>           
>         Although looking at the logs again, I feel like there are two problems -- one that makes niri not start on amdgpu, and another that makes the fallback to nvidia not work either.
>         I can try bisecting the issue later, although it sounds incredibly annoying given that the testing cycle is "nixos rebuild, reboot, disk decrypt, login".

if the changes you want to test only affect the userspace parts of the drivers you might also be able to get away with `systemctl soft-reboot` which will save you the time of disk decryption and firmware
