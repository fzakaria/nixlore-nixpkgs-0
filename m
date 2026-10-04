From: "hectorgray" <hectorgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: separate `writeNu`'s shebang from script contents
Date: Sun, 04 Oct 2026 07:20:01 +0000
Message-ID: <542991.c5977651134@nixpkgs.nixlore.dev>
In-Reply-To: <542991@nixpkgs.nixlore.dev>
References: <542991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542991#issuecomment-5977651134
X-GitHub-Login: hectorgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iniw no worries!

Considering that `makeScriptWriter` writes the shebang as

```bash
echo "#! $interpreterLine" > $out
cat "$contentPath" >> $out
```

What about

```nix
writeNu =
  name: argsOrScript:
  if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
    makeScriptWriter (
      argsOrScript // {
        # Separate the shebang from doc comments attached to `main`.
        interpreter = "${lib.getExe pkgs.nushell} --no-config-file\n";
      }
    ) name
  else
    writeNu name { } argsOrScript;
```

Which is also arguably hacky since `interpreter` apparently isn't a command but a string, but it doesn't add another derivation.
