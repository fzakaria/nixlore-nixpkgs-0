From: "wladerer" <wladerer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Symlinked elements.ini to prevent crash when VESTA binary is called
Date: Mon, 22 Jun 2026 10:54:52 +0000
Message-ID: <534201.c4767521343@nixpkgs.nixlore.dev>
In-Reply-To: <534201@nixpkgs.nixlore.dev>
References: <534201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534201#issuecomment-4767521343
X-GitHub-Login: wladerer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. 

Try 

```bash
nix profile install nixpkgs#vesta-viewer
```

and then run on any supported structure file

```bash
VESTA FMa.cif
```

or just 

```bash 
VESTA
```

I get the following error

```
The file (/nix/store/divs0jkiw9rrvpsjz88h4rgwrfn3w1sw-vesta-viewer-3.5.8/bin/elements.ini) was not opened.
```

Strangely, this is not an issue when I run 

```bash
nix-shell -p vesta-viewer
VESTA
```

I'm not sure why running it with nix-shell is fine but having vesta-viewer in my configuration.nix is not. My guess is that nix-shell -p puts the packages bin in the path where a rebuild does not do that 

Edit: I am using home manager and it seems that this might be contributing to the issue
