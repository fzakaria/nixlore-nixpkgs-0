From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Sun, 04 Jan 2026 20:03:59 +0000
Message-ID: <470256.c3708383442@nixpkgs.nixlore.dev>
In-Reply-To: <470256@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#issuecomment-3708383442
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > May I ask you to add a small test case to `nixos/tests/actual.nix` to ensure this is working as intended? Copying the existing node is probably sufficient.
> > 
> > 
> > Sorry, what exactly do I need to add? Should I edit the existing test or add a separate one?
> 
> Basically edit the same file, leave the current node as-is and add a second one testing with a different data dir:
> 
> ```
>   # ...
> 
>   nodes.machine2 =
>     { ... }:
>     {
>       services.actual.enable = true;
>       # set data dir
>     };
> 
>   testScript = ''
>     start_all()
> 
>     machine.wait_for_open_port(3000)
>     machine.succeed("curl -fvvv -Ls http://localhost:3000/ | grep 'Actual'")
> 
>     machine2.wait_for_open_port(3000)
>     machine2.succeed("curl -fvvv -Ls http://localhost:3000/ | grep 'Actual'")
>   '';
> ```
> 
> I'll review your changes in detail tomorrow

Done
