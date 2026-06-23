From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4_7: init at 4.7-stable
Date: Tue, 23 Jun 2026 16:56:46 +0000
Message-ID: <533148.c4781534523@nixpkgs.nixlore.dev>
In-Reply-To: <533148@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148#issuecomment-4781534523
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, do the logs indicate what the issue might be? Or does mono not normally build on Darwin?

nixpkgs-review didn't get the logs because it's actually `godot-mono.unwrapped` that's failing:

```
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
/nix/var/nix/builds/nix-99914-2038155129/source
cp: cannot stat 'bin/godot_macos_editor_mono.app': No such file or directory
```

It's currently building okay on hydra, so it's possible this is some sort of local problem for me.  I just kicked off a rebuild of master to see if that fails.
