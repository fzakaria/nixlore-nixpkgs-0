From: "gkaganov" <gkaganov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr: respect JAVA_HOME
Date: Thu, 09 Apr 2026 22:14:34 +0000
Message-ID: <507371.c4217976585@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371#issuecomment-4217976585
X-GitHub-Login: gkaganov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > i would like to clarify that this is not about solving any specific issue i have. i have already overridden antlr and using it successfully with jdk25. this is about following the principle of least astonishment.
> 
> Nix has its own way of doing things (which you used to solve your issue). Overriding is not a "hack", it's how the system works. One of nix's main selling points is that you get a predictable, reproducible environment for everybody using the same derivation. It eliminates "but it works on my machine".
> 
> Companies that adopt NixOS do so because they know they can distribute a specific development environment with everything at the required versions. (Financial institutions, for example, won't allow the use of a tool or library they haven't fully vetted.) That includes specifying a particular JRE for a project.
> 
> I went through the same confusion as you when I started using NixOS. It's different from how Java (and Python, and nodejs, ...) usually do things and it can be hard to switch your thinking. If you think of "the principle of least astonishment", nix packages built the nix way deliver zero astonishment.

yea, i get your point. thanks for the explanation! i am admittedly more familiar with the java world than the nix world so sometimes i think the java way first.

for anyone reading this i leave this snippet showing how the jre in this and most other packages can be overridden in a system config:
```
environment.systemPackages = with pkgs; [
  (antlr.override { jre = jdk25_headless; })
];
```
