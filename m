From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impactor: init at 2.7.1
Date: Mon, 19 Oct 2026 09:18:10 +0000
Message-ID: <554137.c6263862477@nixpkgs.nixlore.dev>
In-Reply-To: <554137@nixpkgs.nixlore.dev>
References: <554137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554137#issuecomment-6263862477
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding the darwin error, `failed to produce output path for output 'out'`, meaning that $out was not created. this is probably due to the EOF being improperly indented, so the mkdir/cp never run

[it appears as though](https://leopard-adc.pepas.com/documentation/Darwin/Reference/ManPages/man8/PlistBuddy.8.html) plistbuddy has a `-c` option that will let you run commands instead of piping them to the command

i dont think hardcoding the executable path to plistbuddy is good practice, and i cant find any examples of packages that do this
`re-plistbuddy` from nixpkgs can possibly be used instead? [this is used in other packages](https://github.com/NixOS/nixpkgs/blob/3e91a98945c5e5ae2bdda6f3c8aff08b32842516/pkgs/by-name/wh/whatcable/package.nix#L40) and would support the `-c` switch for running commands

im not sure if you can pass multiple -c switches for multiple commands or if the utility will have to be run twice
i dont have a darwin machine right now to test any of this
