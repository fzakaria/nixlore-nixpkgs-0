From: "luccahuguet" <luccahuguet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claude-code: voice mode fails on non-NixOS PipeWire hosts (ALSA plugin not found)
Date: Sun, 18 Oct 2026 13:03:12 +0000
Message-ID: <575600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575600
X-GitHub-Login: luccahuguet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (`nixpkgs-unstable` at 8edc0c72e3a38faf5434e40d1f19431125fe4b30)

### Describe the bug

On a non-NixOS Linux host whose ALSA default device is PipeWire, `claude-code` voice mode cannot open the microphone:

```
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) [error.core] Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/xlqm12gx3s3f7dc1a5pnfk4p2niw2lri-alsa-lib-1.2.16.1/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
```

On Linux, the wrapper adds `--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ alsa-lib ]}`. That alsa-lib reads the host's ALSA configuration (here `/etc/alsa/conf.d/99-pipewire-default.conf` from Ubuntu's `pipewire-alsa`, which routes `default` to the `pipewire` PCM type). It then looks for the plugin in its own `lib/alsa-lib`, which does not exist. alsa-lib honors `ALSA_PLUGIN_DIR` (`src/dlmisc.c`).

`alsa-utils` already solves this: its wrapper sets `--set-default ALSA_PLUGIN_DIR` to a `symlinkJoin` of `alsa-plugins` and `pipewire` (`withPipewireLib ? true`).

### Steps to reproduce

This uses the same alsa-lib store path as `claude-code`, through the unwrapped `alsa-utils` binary, on a host where ALSA's default device is PipeWire:

1. `au=$(nix build --no-link --print-out-paths github:NixOS/nixpkgs/8edc0c72e3a38faf5434e40d1f19431125fe4b30#alsa-utils)`
2. `env -u ALSA_PLUGIN_DIR "$au/bin/.aplay-wrapped" --capture --duration=1 --format=S16_LE --rate=16000 /dev/null`: prints the error above, then `audio open error: No such device or address`, exit 1.
3. `pw=$(nix build --no-link --print-out-paths github:NixOS/nixpkgs/8edc0c72e3a38faf5434e40d1f19431125fe4b30#pipewire)`
4. `ALSA_PLUGIN_DIR="$pw/lib/alsa-lib" "$au/bin/.aplay-wrapped" --capture --duration=1 --format=S16_LE --rate=16000 /dev/null`: records, exit 0.

In `claude-code` itself, enabling voice mode and starting dictation prints the same error.

### Expected behaviour

Voice mode records from the host's default ALSA device, as `alsa-utils` from the same nixpkgs does.

### Additional context

Workaround, applied locally with Home Manager; with it, `/voice` no longer prints the ALSA error:

```nix
pkgs.symlinkJoin {
  name = "claude-code-${pkgs.claude-code.version}";
  paths = [ pkgs.claude-code ];
  nativeBuildInputs = [ pkgs.makeWrapper ];
  postBuild = ''
    wrapProgram "$out/bin/claude" \
      --set-default ALSA_PLUGIN_DIR "${pkgs.pipewire}/lib/alsa-lib"
  '';
}
```

A packaging fix could follow `alsa-utils` and add `--set-default ALSA_PLUGIN_DIR` next to the existing `LD_LIBRARY_PATH` prefix. Two tradeoffs for the maintainers:

- Closure size: `pipewire`'s runtime closure added about 565 MiB to my profile. A `withPipewireLib`-style flag, as in `alsa-utils`, would keep that opt-out.
- Inheritance: like the `LD_LIBRARY_PATH` prefix, the variable reaches every command `claude` runs. Host-built ALSA programs started from Claude would then load the Nix plugin.

I'm happy to open a PR once there's agreement on the shape.

Drafted with Claude Code (Claude Opus 5.5), which also ran the reproduction; reviewed by me.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.1.5-76070105-generic, Pop!_OS, 24.04 LTS, nobuild`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Determinate Nix 3.21.2) 2.34.7`
- nixpkgs: `not found` (flake-only; package from `nixpkgs-unstable` 8edc0c72)
- claude-code 2.1.293, host glibc 2.39, host PipeWire 1.6.8

### Notify maintainers

@adeci @malo @markus1189 @mirkolenz @omarjatoi @oskarwires @xiaoxiangmoe

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575600
