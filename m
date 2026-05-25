From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flightgear: flightgear: 2024.1.5 -> 2024.1.6-rc1; modernization
Date: Mon, 25 May 2026 09:59:32 +0000
Message-ID: <522052.c4533350700@nixpkgs.nixlore.dev>
In-Reply-To: <522052@nixpkgs.nixlore.dev>
References: <522052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522052#issuecomment-4533350700
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst not all commits evaluate 

```
git checkout 91ce018
[kirillvr@tsutenkaku:~/nixpkgs]$ nix-instantiate -A flightgear
error:
       … while evaluating a branch condition
         at /home/kirillvr/nixpkgs/lib/customisation.nix:322:5:
          321|     # if nonempty, check if the function has defaults for those other args
          322|     if unpassedArgs == { } || all (value: value) (attrValues unpassedArgs) then
             |     ^
          323|       makeOverridable f allArgs

       … in the left operand of the OR (||) operator
         at /home/kirillvr/nixpkgs/lib/customisation.nix:322:28:
          321|     # if nonempty, check if the function has defaults for those other args
          322|     if unpassedArgs == { } || all (value: value) (attrValues unpassedArgs) then
             |                            ^
          323|       makeOverridable f allArgs

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'version' already defined at /home/kirillvr/nixpkgs/pkgs/by-name/fl/flightgear/package.nix:60:3
       at /home/kirillvr/nixpkgs/pkgs/by-name/fl/flightgear/package.nix:62:11:
           61|   # inheriting data for `nix-prefetch-url -A pkgs.flightgear.data.src`
           62|   inherit version data;
             |           ^
```

if it helps, its ok to squash commits per attribute
