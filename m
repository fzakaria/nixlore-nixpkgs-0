From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winetricks: 20250102 -> 20260125
Date: Mon, 26 Jan 2026 23:30:49 +0000
Message-ID: <484159.c3802261681@nixpkgs.nixlore.dev>
In-Reply-To: <484159@nixpkgs.nixlore.dev>
References: <484159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484159#issuecomment-3802261681
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I had a look at the existing winetricks package code, and I have a few suggestions to improve it.

1. Using `wrapProgram` in `postInstall`

We can simplify the runtime dependency handling by using `wrapProgram` to allow us to keep the original winetricks script intact (in bin/.winetricks-wrapped), and inject all required runtime dependencies into the PATH at runtime in the bin/winetricks wrapper script:

```nix

postInstall =
  let
    runtimeDependencies = [
      bash
      cabextract
      coreutils
      curl
      gawk
      gnugrep
      gnused
      gnutar
      gzip
      p7zip
      perl
      unzip
      which
      zenity
    ];
  in
  ''
    wrapProgram $out/bin/winetricks \
      --prefix PATH : "${lib.makeBinPath runtimeDependencies}"
  '';
```

Using `wrapProgram`, we could also disable the auto-update check performed by winetricks.
Updates are handled through nixpkgs, and the auto-update can slow down winetricks startup with a network check:

```nix
wrapProgram $out/bin/winetricks \
  --prefix PATH : "${lib.makeBinPath runtimeDependencies}" \
  --set WINETRICKS_LATEST_VERSION_CHECK "disabled"
```

2. Testing the final script

We could also consider testing the installed script using `versionCheckHook`, which runs the final script using `--version` and checks that winetricks returns the version number to stdout:

```nix
doInstallCheck = true; a
nativeInstallCheckInputs = [ versionCheckHook ];
```

What do you think?
