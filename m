From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Sat, 22 Aug 2026 13:48:20 +0000
Message-ID: <539937.rc3836167589@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3835930141@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3835930141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3836167589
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

> Uhhh, that looks like it shouldn't disable the hooks, and postPatch is a hook afaik. It should just work, unless you ran into problems?

```nix
  gprconfig_kb = applyPatches {
    src = fetchFromGitHub {
      owner = "AdaCore";
      repo = "gprconfig_kb";
      tag = "v${version}";
      hash = "sha256-Oax3Aq+XHiMd823jtVUy43j4Sk7jVfD4cueDCLC0oSc=";
    };

    patches = [
      ./gprconfig_kb-darwin.patch
    ];

    postPatchPhase = ''
      # Install custom compiler description which can detect nixpkgs'
      # GNAT wrapper as a proper Ada compiler. The default compiler
      # description expects the runtime library to be installed in
      # the same prefix which isn't the case for nixpkgs. As a
      # result, it would detect the unwrapped GNAT as a proper
      # compiler which is unable to produce working binaries.
      #
      # Our compiler description is very similar to the upstream
      # GNAT description except that we use a symlink in $out/nix-support
      # created by the cc-wrapper to find the associated runtime
      # libraries and use gnatmake instead of gnatls to find GNAT's
      # bin directory.

      install -m644 ${./nixpkgs-gnat.xml} db/nixpkgs-gnat.xml
    '';
  };
```

This is what I used, and from the logs, `postPatchPhase` didn't run, and I get an xmlada build error.
