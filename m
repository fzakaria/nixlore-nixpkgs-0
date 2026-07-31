From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: 0.21.1 -> 0.22.0
Date: Fri, 31 Jul 2026 02:15:40 +0000
Message-ID: <547295.c5138486424@nixpkgs.nixlore.dev>
In-Reply-To: <547295@nixpkgs.nixlore.dev>
References: <547295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547295#issuecomment-5138486424
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say it's because of this:
```
nix-repl> legacyPackages.x86_64-darwin.supersonic
error:
       … while evaluating the attribute 'x86_64-darwin.supersonic'
         at /nix/store/7w6bqpk6kymy7394x97x5zbdz2f6w3fn-source/lib/attrsets.nix:987:47:
          986|   */
          987|   nameValuePair = name: value: { inherit name value; };
             |                                               ^
          988|

       … while calling the 'throw' builtin
         at /nix/store/7w6bqpk6kymy7394x97x5zbdz2f6w3fn-source/lib/trivial.nix:1003:37:
         1002|   */
         1003|   throwIf = cond: msg: if cond then throw msg else x: x;
             |                                     ^
         1004|

       error: Nixpkgs 26.11 has dropped support for x86_64-darwin.

       The 26.05 stable branch still supports x86_64-darwin, and will
       receive security fixes until the end of 2026. If you use channels,
       you can switch to 26.05 as follows:

           $ sudo nix-channel --add https://nixos.org/channels/nixpkgs-26.05-darwin nixpkgs
           $ sudo nix-channel --update

       If this doesn’t work, you may need to run:

           # Lack of sudo is deliberate:
           $ nix-channel --remove nixpkgs

       If you use flakes, switch your flake input:

           inputs.nixpkgs = {
             url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
           };

       See the release notes for more information and alternatives:

         https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.11
```
