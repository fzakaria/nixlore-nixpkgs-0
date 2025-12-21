From: "kalvinarts" <kalvinarts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.torchWithRocm: Memory access fault on Strix Halo AMD RYZEN AI MAX+ 395 w/ Radeon 8060S (GFX1151)
Date: Sun, 21 Dec 2025 04:17:38 +0000
Message-ID: <472876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472876
X-GitHub-Login: kalvinarts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`python313Packages.torchWithRocm` is not working using Strix Halo 8060S iGPU:

```
Memory access fault by GPU node-1 (Agent handle: 0x55555d5a0d60) on address 0x7ffff5096000. Reason: Page not present or supervisor privilege.
```

Probably the the problem is with the current rocm version in stable (6.4.3)


### Steps to reproduce

Use this shell config:

flake.nix
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

  outputs =
    { self, nixpkgs }:
    let
      pkgs = import nixpkgs { system = "x86_64-linux"; };
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = [
          (pkgs.python313.withPackages (
            ps: with ps; [
              torchWithRocm
            ]
          ))
        ];

        shellHook = ''
          echo "Now entering the Python environment..."
        '';
      };
    };
}
```

And this python script:

dummy_net.py
```python
import torch
import torch.nn as nn
import torch.nn.functional as F


class DummyNet(nn.Module):
    def __init__(self, input_size, hidden_size, output_size):
        super(DummyNet, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, output_size)

    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.fc2(x)
        return x


if __name__ == "__main__":
    # Example usage
    input_dim = 10
    hidden_dim = 5
    output_dim = 1

    model = DummyNet(input_dim, hidden_dim, output_dim)

    # Move model to the selected device
    device = "cuda" if torch.cuda.is_available() else "cpu"
    try:
        model = model.to(device)
        print(f"Model moved to device {device}")
    except Exception as e:
        print(f"Error moving model to device {device}: {e}")
        print("Falling back to CPU")
        device = torch.device("cpu")
        model = model.to(device)

    print(model)

    # Test with dummy data
    dummy_input = torch.randn(1, input_dim)
    output = model(dummy_input)
    print(f"Output shape: {output.shape}")
```

Run `nix develop` and inside the shell `python dummy_net.py`

It will output something like this:

`Memory access fault by GPU node-1 (Agent handle: 0x55555d5a0d60) on address 0x7ffff5096000. Reason: Page not present or supervisor privilege.`


### Expected behaviour

It should work as if using the CPU

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Now entering the Python environment...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 25.11 (Xantusia), 25.11.20251215.c6f52eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/h804a5w2y4cqmzkrcgp37m8804ialqi4-source

### Notify maintainers

@LunNova 

---

**Note for maintainers:** I hope [this PR](https://github.com/NixOS/nixpkgs/pull/469378) will solve it :)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472876
