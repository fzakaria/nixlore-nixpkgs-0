From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yabai: fails to dlopen/load due to missing LC_UUID
Date: Thu, 30 Jul 2026 07:00:21 +0000
Message-ID: <547323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547323
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

yabai's scripting addition cannot be loaded into Dock on macOS 27 golden gate.

`yabai --load-sa` reports success, and exits 0, but the payload doesn't actually load, so all features that require the scripting addition silently no-op: space create/destroy/move/focus. window move works b/c doesn't depend on sa

Root cause: the nixpkgs build passes `-Wl,-no_uuid`, so the scripting-addition payload dylib is built without an `LC_UUID` load command. On macOS 27, dyld refuses to `dlopen` any Mach-O that lacks `LC_UUID`:

    dlopen(.../payload.bundle/Contents/MacOS/payload, 0x0006): ... (missing LC_UUID load command)

The `-Wl,-no_uuid` flag was added in commit 3e76a1b13ed2 ("yabai: remove Mach-O UUIDs") to make rebuilds reproducible. It was harmless before, but now, it seems to cause an issue.

Mach injection works just fine, but the `dlopen` fails.

I am using a fork of yabai at https://github.com/AhsanFazal/yabai.

That shouldn't affect anything, as the fork changes the dock offsets, not the logic regarding dlopen.

### Steps to reproduce

1. On macOS 27, install `yabai` from from the fork at https://github.com/AhsanFazal/yabai with an overlay
2. Run `sudo $(which yabai) --load-sa` (exits 0).
3. `yabai -m space --focus 2` returns rc 0 but the display never switches; focusing the current space reports "cannot focus an already focused space".
4. Confirm the payload is not loaded: `sudo vmmap $(pgrep -x Dock) | grep -c payload` prints 0, and Dock logs show no `[yabai-sa] now listening..`
5. Confirm the cause directly:
   `otool -l /Library/ScriptingAdditions/yabai.osax/Contents/Resources/payload.bundle/Contents/MacOS/payload | grep -c LC_UUID` -> 0
   Loading it in any process fails with `dlopen(...): (missing LC_UUID load command)`.

### Expected behaviour

The scripting addition loads into Dock and space/window focus commands work. The payload dylib should carry an `LC_UUID` load command so macOS 27 dyld accepts the `dlopen`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

diagnosed with help from Claude Opus 5

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/aiapnjc6w07cz0jxy8s3j8cg1vfh1k8b-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@khaneliman

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547323
