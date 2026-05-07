From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 17:09:51 +0000
Message-ID: <516854.c4399311646@nixpkgs.nixlore.dev>
In-Reply-To: <516854@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#issuecomment-4399311646
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do you want to submit this in nixpkgs ? what project uses it ? can't you expose it in a flake ?
> 
> If you wish to add it to nixpkgs, it's fine to challenge some rules but eventually maintainers have the last word as THEY will have to dedicate their time for free to help with your code. Having a single workflow helps the maintainers, if every package does things differently it's a headache. Standardization has more value than closure size or whatever.
> 
> Right now we are doing bulk updates because of historical reasons. This might change with the by-name/ workflow but till then please conform to the workflow.
> 
> If I may add please work on your communication, there is a pattern of dismissing reviews, mixing 10 different concerns in one issue, spamming 4 messages in 2 minutes. Put yourself in the shoes of a maintainer who works for free and doesn't care about your package, and in my case is also a bit (or a lot depending who you ask) dumb: more than one controversial topic I get lost and close my tab.

Fair enough.

I just really wanted to remove the wrapper from it.

I want to remove the wrapper because A, the makefile already wraps it, B, the nixpkgs luarocks stuff wraps the file with the same paths 2 times over via 2 nested wrapper scripts.

This does not make a lot of sense. And running 2 wrapper scripts before the program takes an amount of time that approaches the amount of time it takes to parse the toml file which you are intending to parse (it is very fast). That feels bad for obvious reasons.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/lua.section.md#packaging-a-library-manually-packaging-a-library-manually

^ I was following these instructions, I thought they applied for here, so I figured I would try submitting one that follows this set of instructions instead.

It appears they do not apply here, and all things must be packaged by luarocks.

I suppose that is OK, and I have been told about a way to avoid wrapping it and still use luarocks.

So I will try this, and report back with how it goes.

There are a few considerations with this.

1, and already answered, if I use withPackages to include more packages, I have confirmed that my executable can see them without being wrapped

2, if I build it via ONLY luarocks and no nix, can it still see the other luarocks packages

> Why do you want to submit this in nixpkgs?

I was hoping to use this in nix-wrapper-modules, which has only nixpkgs as a flake input.

I want to use it because it will make several wrapper modules much simpler, and will improve the flexibility of our toml type options.

To use it, because it only has the 1 input, it needs to be accessible in nixpkgs. And also cached, otherwise the result will be slower.

Closure size is quite important to the above endeavor, hence why I wanted to remove luarocks and whatever that includes from the closure. However, even with luarocks it is smaller than `pkgs.remarshal`, in terms of both the closure and the actual filesize of the built derivation. And it will eliminate the requirement for a whole extra dependency in some scenarios, so, I suppose it is still an improvement even with luarocks included. Assuming I can figure out how to make buildLuarocksPackage only wrap it 1 time, of course.

Edit:

Ok. So, not wrapping it further works perfectly with the nix builder still.

But not wrapping it further does not work with ONLY luarocks and no nix.

So, it appears I should be finding a way to remove the wrapping in nix but only in nix

Problem is, all the ways I have tried to do this so far have failed.

Edit 2:

Ok, so I found out what I believe to be the only way to do this that works.

I have tried several other ways which I believed would work, using luarocksConfig or extraConfig and all those, but none of those had any effect. Why? No idea. It would appear that they are being added to the generated config file, so this may be a luarocks bug? regardless, it appears that deploy.wrap_bin_scripts works in the rockspec, but wrap_bin_scripts in the config file does not work.

```nix
  tomlua = prev.tomlua.overrideAttrs (old: {
    postConfigure = ''
      chmod +w "$rockspecFilename"
      echo "deploy = { wrap_bin_scripts = false, }" >> "$rockspecFilename"
    '';
    checkPhase = ''
      runHook preCheck
      runHook postCheck
    '';
    installCheckPhase = ''
      runHook preInstallCheck
      make test
      runHook postInstallCheck
    '';
  });
```

^ Ended up with this.

It also would appear that there is no way to make it use `pkgs.makeBinaryWrapper` instead, which would be nice, but not necessary I suppose. That being said, buildLuarocksPackage doesn't do anything that pkgs.makeBinaryWrapper can't do, so maybe it is worth switching which one it uses?
