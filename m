From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] fishPlugins.pure: 4.15.0 -> 4.18.0
Date: Mon, 17 Aug 2026 18:16:20 +0000
Message-ID: <553178.c5318531611@nixpkgs.nixlore.dev>
In-Reply-To: <553178@nixpkgs.nixlore.dev>
References: <553178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553178#issuecomment-5318531611
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The final attrs pattern does not seem to be implemented for fish on stable.

```
❯ nix build -f . fishPlugins.pure -L -j0
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/marcel/workspace/nuschtos/nixpkgs3/lib/customisation.nix:322:7:
          321|     if unpassedArgs == { } || all (value: value) (attrValues unpassedArgs) then
          322|       makeOverridable f allArgs
             |       ^
          323|     else

       … while evaluating a branch condition
         at /home/marcel/workspace/nuschtos/nixpkgs3/lib/customisation.nix:174:9:
          173|         in
          174|         if isAttrs result then
             |         ^
          175|           result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a function: «lambda @ /home/marcel/workspace/nuschtos/nixpkgs3/pkgs/shells/fish/plugins/pure.nix:9:18»
       ```
