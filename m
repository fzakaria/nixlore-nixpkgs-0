From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: prevent duplication from reimport
Date: Fri, 03 Apr 2026 19:53:08 +0000
Message-ID: <506165.c4184968089@nixpkgs.nixlore.dev>
In-Reply-To: <506165@nixpkgs.nixlore.dev>
References: <506165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506165#issuecomment-4184968089
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Some niche scenarios could see this module being added twice.
> 
> Can you specify what that scenario is? If we are going to merge this we need a way to verify what was broken before and that this actually fixes it.

So, basically

modules get moduleType as an argument.

I have a usage of modules where they are evaluated separately on a per program basis

I wanted to be able to use the modules as submodules. That works great

I then made a function for making a nixos or home manager module that makes a submodule option which contains the thing and installs its result.

I wanted the modules to be able to specify more than that, so they could describe how they are to be installed as well.

https://github.com/BirdeeHub/nix-wrapper-modules/pull/405

^ came up with this. It seemed to work great.

```nix
                      lib.mkOption {
                        type = moduleType;
                        default = { };
                      };
```

^ it makes a module in a readOnly option, with a submodule option like that, to do this exporting of itself as an option.

That in and of itself is only 1 application of the name argument. So far so good. You can import it in a nixos or home manager config, and it just works.

However. If I import that module into a nixos or home manager configuration, and try to grab it from config of that nixos or home manager evaluation and grab the install module from that in a different home manager or nixos configuration [like in this commented out code](https://github.com/BirdeeHub/birdeeSystems/blob/2b586f5d307bed9b4d06a6947c5f3daaf36cf176/default.nix#L178-L181), it picks up both `_module.args.name`, and throws saying I need to mkForce one of them.

I can't make the helper itself `mkForce` for `_module.args.name` either. This is because I would need to override the `merge.v2` function of the `submodule` type to do so, because I can't use `_module.args.name` to set `_module.args.name`, which would break type merging. So, I would need to make a separate type with a new merge behavior. But only `submodule` types support nested option declarations, that is hardcoded. So I can't do that, I need to use the `submodule` type as is.

So, I either need this module to be deduplicated, or some way that doesn't go through the module system but is accessible inside one to grab loc or name from so that I can use mkForce on _module.args.name in the helper in some way simply to avoid it throwing an error, or some way to define a variant of a submodule type that still supports both nested option declaration, and type merging.
