From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: add patch jar to fix terracotta
Date: Wed, 26 Nov 2025 15:21:24 +0000
Message-ID: <465171.rc2565423354@nixpkgs.nixlore.dev>
In-Reply-To: <465171.patch.0e3b99e22e73@nixpkgs.nixlore.dev>
References: <465171@nixpkgs.nixlore.dev> <465171.patch.0e3b99e22e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465171#discussion_r2565423354
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix

```
➜ nix path-info --recursive ./result/ | grep jdk

/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10
/nix/store/j29aw4vdyzglbwbx7gv3bb4nn6zxwwls-openjdk-17.0.17+10
/nix/store/p53yyz63ffmnawy30p8n1516b42dyhf1-openjdk-21.0.9+10
```

we have two openjdk21 in the closure, could we remove one here? 
How about
```
 minecraftJdks ? [
    jdk17
    hmclJdk
],
```
