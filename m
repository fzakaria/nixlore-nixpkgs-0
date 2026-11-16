From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] batmon: add update script
Date: Mon, 16 Nov 2026 21:59:16 +0000
Message-ID: <589182.rc4592183667@nixpkgs.nixlore.dev>
In-Reply-To: <589182.patch.b0f8c222915b@nixpkgs.nixlore.dev>
References: <589182@nixpkgs.nixlore.dev> <589182.patch.b0f8c222915b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589182#discussion_r4592183667
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batmon/package.nix b/pkgs/by-name/ba/batmon/package.nix
> @@ -17,6 +19,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-F0lC7ELvuRCnvTWrtTEedb9j8SF2Al6XXx0PJqa7E98=";
>  
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];

The check fails for me
```

Executing versionCheckPhase
Did not find version 0.2.0 in the output of the command /nix/store/p1dlxlcaajq54mc75wnh4zprx8wjzkyi-batmon-0.2.0/bin/batmon --version
batmon 0.0.1
Did not find version 0.2.0 in the output of the command /nix/store/p1dlxlcaajq54mc75wnh4zprx8wjzkyi-batmon-0.2.0/bin/batmon --help
Interactive batteries viewer.

The following commands are supported while in batmon:

* Right: move to next tab

* Left: move to previous tab

* Q, Ctrl+C, Esc: close viewer

Usage: batmon [OPTIONS]

Options:
  -v, --verbose...
          Verbosity level, might be repeated up to 5 times (-vvvvv). Log is accessible from the stderr

  -d, --delay <DELAY>
          Delay between updates, in seconds
          
          [default: 1]

  -u, --units <UNITS>
          Measurement units displayed
          
          [default: human]
          [possible values: human, si]

  -h, --help
          Print help (see a summary with '-h')

  -V, --version
          Print version
```
