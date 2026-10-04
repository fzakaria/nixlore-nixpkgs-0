From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: separate `writeNu`'s shebang from script contents
Date: Sun, 04 Oct 2026 06:45:59 +0000
Message-ID: <542991.c5977428235@nixpkgs.nixlore.dev>
In-Reply-To: <542991@nixpkgs.nixlore.dev>
References: <542991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542991#issuecomment-5977428235
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about this :( I see two alternatives:

- We adapt the implementation to handle this:

```nix
writeNu =
  name: argsOrScript:
  if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
    script:
    makeScriptWriter (argsOrScript // { interpreter = "${lib.getExe pkgs.nushell} --no-config-file"; })
      name
      # Separate the shebang from doc comments attached to `main`.
      (
        if lib.isString script then
          "\n${script}"
        else
          pkgs.runCommandLocal "${baseNameOf name}.nu" { } ''
            { echo; cat "${script}"; } > $out
          ''
      )
  else
    writeNu name { } argsOrScript;
```

Quite hacky but I don't really see another way to do it.

- We revert the PR and fix it upstream (make nushell not consider shebang lines part of doc comments)
