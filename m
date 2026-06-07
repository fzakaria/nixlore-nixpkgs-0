From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat{,13,14,15,16}Packages: 25.0.0 -> 26.0.0, fix build
Date: Sun, 07 Jun 2026 15:08:23 +0000
Message-ID: <521558.c4643054707@nixpkgs.nixlore.dev>
In-Reply-To: <521558@nixpkgs.nixlore.dev>
References: <521558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521558#issuecomment-4643054707
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with `gnat16Packages.gnatprove I get an info, that the knowledge base  can't find the tool chain. IIRC there was a patch to the knowledge base in gprbuild to address nixos specifics. 
> ```
> ~> gnatprove -P sort.gpr
> kb: info: can't find a toolchain for the following configuration: language 'Ada', target 'x86_64-linux', default runtime
> ```
> 
> In all-packages.nix the gnatPackages is still at gnat13Packages, it could also be updated to be in line with the default gnat version.
> 
> Othrewise I can compile, run and proof a small gpr ada/spark project with all gnat / gnatprove / gprbuild versions. 

Thanks for looking at this! It'll take me a few days to look into the gnatprove toolchain detection, but hopefully it'll be quick. For the gnat bump, I actually split it into a separate PR so it'll get the staging changes and properly work with the new `aarch64-darwin` support (#522847).
