From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vacuum-tube: init at 1.3.15
Date: Sat, 23 Aug 2025 20:28:14 +0000
Message-ID: <427703.r3148896988@nixpkgs.nixlore.dev>
In-Reply-To: <427703@nixpkgs.nixlore.dev>
References: <427703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427703#pullrequestreview-3148896988
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and works as well as you expect YouTube clients to work (intermittently if you don't have a Google account).

**nitpick**: remove comments in build phases 

Don't have comments in phases since changing them will trigger a rebuild and also [1], I'd just recommend removing this comment since your implementation speaks for itself. 

1: we can see the comment within the phase code itself (\n -> newlines for readability)
```
nix-repl> vacuum-tube.installPhase
"runHook preInstall

mkdir -p $out/opt
cp -r ./dist/*-unpacked $out/opt/VacuumTube

# Install icons
for i in 16 32 48 64 256 512; do
  install -Dm644 \"assets/icons/$i\"x\"$i.png\" \\
    \"$out/share/icons/hicolor/$i\"x\"$i/apps/rocks.shy.VacuumTube.png\"
done

install -Dm644 flatpak/rocks.shy.VacuumTube.desktop $out/share/applications/VacuumTube.desktop

substituteInPlace $out/share/applications/VacuumTube.desktop \\
  --replace-fail 'Exec=startvacuumtube' 'Exec=VacuumTube'

makeWrapper \"/nix/store/f6v9qh3jmp8in7hwmhvfdsxfyqx24aym-electron-37.3.1/bin/electron\" \"$out/bin/VacuumTube\" \\
  --add-flags \"$out/opt/VacuumTube/resources/app.asar\" \\
  --add-flags \"\\\${NIXOS_OZONE_WL:+\\\${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}\"

runHook postInstall
"

```

Reviewed-by: ghost <ghost@users.noreply.github.com>
