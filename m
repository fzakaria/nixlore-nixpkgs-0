From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make the default ld interpreter path work like /usr/bin/env already does
Date: Tue, 17 Mar 2026 03:41:30 +0000
Message-ID: <490000.c4072127300@nixpkgs.nixlore.dev>
In-Reply-To: <490000@nixpkgs.nixlore.dev>
References: <490000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490000#issuecomment-4072127300
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally don't think setting the ldso to `bintools.dynamicLinker` is good default as NixOS is mainly about reproducibility (there are things that are difficult here like GPU drivers). The `programs.nix-ld.enable = true` is almost the same thing but also gives you ability to configure what libraries get exposed to the default dynamic loader.

The way that would let you have FHS with the include paths etc is to use the buildFHSEnv <https://nixos.org/manual/nixpkgs/stable/#sec-fhs-environments>. I do wish there was more convenience commands in nix that let you do basically this but for derivation or simply list of packages from command line without having to write the shell.nix every time, but that's minor thing for me personally anyways.
