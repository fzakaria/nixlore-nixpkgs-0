From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/version.nix: Do not define IMAGE_VERSION
Date: Tue, 07 Jul 2026 11:48:38 +0000
Message-ID: <518546.rc3536135314@nixpkgs.nixlore.dev>
In-Reply-To: <518546.patch.800bdef4df93@nixpkgs.nixlore.dev>
References: <518546@nixpkgs.nixlore.dev> <518546.patch.800bdef4df93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518546#discussion_r3536135314
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix

Is there a reason not to do:

```suggestion
    lib.filterAttrs (_: v: v != null) {
```
or

```suggestion
    lib.filterAttrs (_: lib.isString) {
```

And then
```nix
IMAGE_VERSION = config.system.image.version;
```
?

That way if we want other attrs to be truely optional we can just define `null` instead of `""` and they'll be filtered out
