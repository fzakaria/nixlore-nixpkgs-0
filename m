From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atmos: 1.194.1 -> 1.212.0
Date: Mon, 20 Apr 2026 17:06:40 +0000
Message-ID: <503719.r4141978866@nixpkgs.nixlore.dev>
In-Reply-To: <503719@nixpkgs.nixlore.dev>
References: <503719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503719#pullrequestreview-4141978866
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503719`
Commit: `1413e1fd3a33975c650570ed16410615953e1c7a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- atmos

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

atmos
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/z5yx2c06q4j9n99lxwam96dkyh3idffz-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./.
github.com/bearsh/hid/libusb/libusb/os/udev: exec: &quot;pkg-config&quot;: executable file not found in $PATH</pre>

I think the [upstream hid bump](https://github.com/cloudposse/atmos/commit/1bd3d6a7f3dfd0dbe86697c3d882135f4a5a50c0) changed the build deps.

Unsure why the build succeeded for me once, but I think we need to either disable CGO or properly pass in pkgs-config & libusb1. The build succeeds w/ libusb1 but the output has no references to libusb, so I think it is safe to just disable CGO.
