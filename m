From: "richardxia" <richardxia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: `__structuredAttrs` and split outputs
Date: Sat, 07 Nov 2026 19:35:17 +0000
Message-ID: <581116.c6712056653@nixpkgs.nixlore.dev>
In-Reply-To: <581116@nixpkgs.nixlore.dev>
References: <581116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581116#issuecomment-6712056653
X-GitHub-Login: richardxia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this change broke the package on macOS, where I'm now getting:

```
mv: cannot stat '/nix/store/2k3sxcjkjp83rx6zrnv85bjgp8pbiii9-keepassxc-2.8.0/share/keepassxc/docs/': No such file or directory
error: Cannot build '/nix/store/ac1fbx8b9i7h50hp4b5sciccmg415dah-keepassxc-2.8.0.drv'.
       Reason: builder failed with exit code 1.
```

On macOS/Darwin, the paths are different, since it actually creates a Mac application, like:

```
/nix/store/2k3sxcjkjp83rx6zrnv85bjgp8pbiii9-keepassxc-2.8.0/Applications/KeePassXC.app/
```

I'm not very knowledgeable about Nix in general or about what this `__structuredAttrs` is about, but it seems to me that this probably needs to be excluded from Darwin builds.
