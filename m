From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasmtime: binary missing from PATH
Date: Wed, 08 Oct 2025 16:46:04 +0000
Message-ID: <449638.c3382410100@nixpkgs.nixlore.dev>
In-Reply-To: <449638@nixpkgs.nixlore.dev>
References: <449638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449638#issuecomment-3382410100
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pgattic in case it's helpful, the last commit that was the tip of the `nixpkgs-unstable` branch before this breakage is ca77296380960cd497a765102eeb1356eb80fed0, and the last commit that was the tip of the `nixos-unstable` branch before this breakage is 8eb28adfa3dc4de28e792e3bf49fcf9007ca8ac9. So for instance, if you're in a flake with `inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable"` and just want to revert your `flake.lock` to something that works, you can run this command:

```sh
nix flake update nixpkgs --override-input nixpkgs github:NixOS/nixpkgs/ca77296380960cd497a765102eeb1356eb80fed0
```

Or similarly if you have `inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable"`, you could run this:

```sh
nix flake update nixpkgs --override-input nixpkgs github:NixOS/nixpkgs/8eb28adfa3dc4de28e792e3bf49fcf9007ca8ac9
```
