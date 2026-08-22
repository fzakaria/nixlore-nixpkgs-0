From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Sat, 22 Aug 2026 13:36:01 +0000
Message-ID: <539937.rc3836146124@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3835930141@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3835930141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3836146124
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
> @@ -11,15 +11,47 @@
> [...]
> -    name = "gprconfig-kb-${version}-src";
> -    owner = "AdaCore";
> -    repo = "gprconfig_kb";
> -    rev = "v${version}";
> -    sha256 = "09x1njq0i0z7fbwg0mg39r5ghy7369avbqvdycfj67lpmw17gb1r";
> -  };
> -in
> +  gprconfig_kb = stdenv.mkDerivation (finalAttrs: {

```nix
  applyPatches = lib.extendMkDerivation {
        # ...
        # unconditionally disable phases that are we don't want
        phases = [
          "unpackPhase"
          "patchPhase"
          "installPhase"
        ];
```

Since postPatchPhase is disabled by applyPatches, should I override installPhase instead?
