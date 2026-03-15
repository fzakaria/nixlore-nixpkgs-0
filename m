From: "Stroopwafe1" <Stroopwafe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender: glTF import of Draco-encoded model fails
Date: Sun, 15 Mar 2026 15:59:52 +0000
Message-ID: <500110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500110
X-GitHub-Login: Stroopwafe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Blender has the ability to import glTF models where the binary chunk is encoded with draco compression by Google.
The official blender binaries from https://builder.blender.org/download/daily/ import these files correctly, but the nixpkgs blender does not.

Additional context from the reported issue in KhronosGroup's repo: https://github.com/KhronosGroup/glTF-Blender-IO/issues/2662

### Steps to reproduce

1. Open NixOS packed blender
2. Try to import a [draco-compressed glb file](https://github.com/google/draco/blob/main/testdata/Box/glTF_Binary/Box_Draco.glb)
3. See the file fail to import

1. Download and extract an the official blender build from https://cdn.builder.blender.org/download/daily/archive/blender-5.1.0-candidate+v51.f81ba283659c-linux.x86_64-release.tar.xz
2. Run the binary with nixGL+nix-alien wrapper (`nix run --impure github:guibou/nixGL --override-input nixpkgs nixpkgs/nixos-unstable -- nix run github:thiagokokada/nix-alien -- ./blender`)
3. Import the same file again
4. See the file import correctly

### Expected behaviour

The blender package should follow the same behaviour as the official blender binary

### Screenshots

_No response_

### Relevant log output

```console
$ blender
15:20:11 | INFO: Data are loaded, start creating Blender stuff
15:20:11 | INFO: Blender create Mesh node 0
15:20:11 | INFO: Draco Decoder: Decode primitive [unnamed]
DracoDecoder | Decoded 0 vertices, 0 indices
15:20:11 | WARNING: Draco Decoder: Index count of accessor and decoded index count does not match. Updating accessor.
15:20:11 | WARNING: Draco Decoder: Vertex count of accessor and decoded vertex count does not match for attribute NORMAL. Updating accessor.
15:20:11 | WARNING: Draco Decoder: Vertex count of accessor and decoded vertex count does not match for attribute POSITION. Updating accessor.
15:20:11 | INFO: glTF import finished in 0.01s

$ nix run --impure github:guibou/nixGL --override-input nixpkgs nixpkgs/nixos-unstable -- nix run github:thiagokokada/nix-alien -- ./blender
Unable to find 'libwayland-client.so'
16:42:40 | INFO: Data are loaded, start creating Blender stuff
16:42:40 | INFO: Blender create Mesh node 0
16:42:40 | INFO: Draco Decoder: Decode primitive [unnamed]
DracoDecoder | Decoded 24 vertices, 36 indices
16:42:40 | INFO: glTF import finished in 0.00s
```

### Additional context

This is not a duplicate of https://github.com/NixOS/nixpkgs/issues/217921 because that is for exporting

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.20260128.fa83fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/vl17kg85iryyjyf114vkqzskn7s9d5x5-source`


### Notify maintainers

@amarshall @veprbl 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500110
