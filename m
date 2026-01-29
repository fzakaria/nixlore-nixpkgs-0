From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: crashes when opening a project on aarch64-darwin
Date: Thu, 29 Jan 2026 19:19:13 +0000
Message-ID: <485083.c3819777443@nixpkgs.nixlore.dev>
In-Reply-To: <485083@nixpkgs.nixlore.dev>
References: <485083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485083#issuecomment-3819777443
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did have to do one ugly hack to make the metal driver compile:

```
          # https://github.com/godotengine/godot/issues/107199
          + lib.optionalString (lib.versionAtLeast version "4.5") ''
            substituteInPlace drivers/metal/SCsub \
              --replace-fail \
                'env_metal.Append(CCFLAGS=["-fmodules", "-fcxx-modules"])' \
                ""
          ''
```

It could certainly be related.  I'll have to investigate a bit more.
