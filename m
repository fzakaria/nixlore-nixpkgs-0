From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: separate `writeNu`'s shebang from script contents
Date: Fri, 24 Jul 2026 14:56:28 +0000
Message-ID: <542991.rc3646239841@nixpkgs.nixlore.dev>
In-Reply-To: <542991.rc3643145184@nixpkgs.nixlore.dev>
References: <542991@nixpkgs.nixlore.dev> <542991.rc3643145184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542991#discussion_r3646239841
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -877,12 +877,16 @@ rec {
> [...]
>          argsOrScript // { interpreter = "${lib.getExe pkgs.nushell} --no-config-file"; }
> -      ) name
> +      ) name "\n${script}"
>      else
> -      makeScriptWriter { interpreter = "${lib.getExe pkgs.nushell} --no-config-file"; } name argsOrScript;
> +      makeScriptWriter {
> +        interpreter = "${lib.getExe pkgs.nushell} --no-config-file";
> +      } name "\n${argsOrScript}";

What do you think about this:

```nix
writeNu =
  name: argsOrScript:
  let
    hasArgs = lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript;
    args = (if hasArgs then argsOrScript else { }) // {
      interpreter = "${lib.getExe pkgs.nushell} --no-config-file";
    };
    # Separate the shebang from doc comments attached to `main`.
    writeScript = script: makeScriptWriter args name "\n${script}";
  in
  if hasArgs then writeScript else writeScript argsOrScript;
```

A bit more intrusive than my original change, but does add only one literal.
