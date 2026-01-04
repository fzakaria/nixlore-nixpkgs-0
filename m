From: "cjimti" <cjimti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubefwd: 1.22.5 -> 1.25.9
Date: Sun, 04 Jan 2026 04:57:46 +0000
Message-ID: <476762.c3707659797@nixpkgs.nixlore.dev>
In-Reply-To: <476762@nixpkgs.nixlore.dev>
References: <476762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476762#issuecomment-3707659797
X-GitHub-Login: cjimti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras 

> 
> ```
> FATA[21:29:38] Failed to setup API network: failed to add hosts entry: open /etc/hosts: read-only file system
> ```
> 
> same as #420646

Thanks for testing! Yes, this is a known NixOS limitation (as noted in #420646) - NixOS symlinks /etc/hosts to the read-only Nix store.

kubefwd works on:
  - macOS (with or without Nix)
  - Non-NixOS Linux distros (Ubuntu, Debian, Arch, Fedora, etc.)
  - Any system with a writable /etc/hosts

 On NixOS specifically, you'd need to configure /etc/hosts to be mutable, which requires NixOS configuration changes like:

```
  environment.etc.hosts.mode = "0644";
```

This is an upstream architectural constraint rather than a packaging issue, kubefwd fundamentally requires write access to `/etc/hosts` to add service hostname entries. The package itself builds and runs correctly.
