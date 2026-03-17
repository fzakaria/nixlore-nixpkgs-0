From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make the default ld interpreter path work like /usr/bin/env already does
Date: Tue, 17 Mar 2026 03:20:17 +0000
Message-ID: <490000.c4072070095@nixpkgs.nixlore.dev>
In-Reply-To: <490000@nixpkgs.nixlore.dev>
References: <490000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490000#issuecomment-4072070095
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to do this but don't want nix-ld for some reason, then you can add:
> 
> environment.ldso = pkgs.stdenv.cc.bintools.dynamicLinker;
> 
> in your configuration.nix / flake. Obviously this will fail for any binary that expects additional libraries in /usr/lib.

Incredible! So the obviously correct default behavior is there, behind one line of config.

Let me make clear my stance on the three different settings we have been discussing in this issue:

### Current Status Quo

```nix
  environment.stub-ld.enable = true;
```

Heinous. Makes it impossible to tell whether an error occurred from `execve` or the child process.

### Previous Status Quo

```nix
  environment.stub-ld.enable = false;
```

Not great, but an understandable mistake for early NixOS developers to make. I see why it used to be the default, but we can do better, as I outlined in this issue.

### Obviously Correct Default

```nix
  environment.stub-ld.enable = false;
  environment.ldso = pkgs.stdenv.cc.bintools.dynamicLinker;
```



I'll go ahead and fix this on my computers, but users deserve better defaults.
