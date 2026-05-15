From: "denbeigh2000" <denbeigh2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ollama: fix build on darwin
Date: Fri, 15 May 2026 00:22:55 +0000
Message-ID: <518095.c4455787431@nixpkgs.nixlore.dev>
In-Reply-To: <518095@nixpkgs.nixlore.dev>
References: <518095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518095#issuecomment-4455787431
X-GitHub-Login: denbeigh2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken builds of `ollama` on 25.11 on darwin. [`ollama` is pinned to `0.21.1`](https://github.com/NixOS/nixpkgs/blob/1b7b2be632b7967f8431061349896e7ae13c698d/pkgs/by-name/ol/ollama/package.nix#L144), but the [`nemotron` model wasn't introduced until `0.22.0`](https://github.com/ollama/ollama/releases/tag/v0.22.0), leading to this error:

```
building '/nix/store/6jvg52qlikzl1wi0w06pzib3h2bvp509-ollama-0.21.1.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/3ws1lymc0klc63y5nnl2pz5w9f4gni94-source
source root is source
Running phase: patchPhase
rm: cannot remove 'model/models/nemotronh/model_omni_test.go': No such file or directory
error: Cannot build '/nix/store/6jvg52qlikzl1wi0w06pzib3h2bvp509-ollama-0.21.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/afhy558806dc458hcv5pqz3r664d8h7m-ollama-0.21.1
       Last 6 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/3ws1lymc0klc63y5nnl2pz5w9f4gni94-source
       > source root is source
       > Running phase: patchPhase
       > rm: cannot remove 'model/models/nemotronh/model_omni_test.go': No such file or directory
       For full logs, run:
         nix log /nix/store/6jvg52qlikzl1wi0w06pzib3h2bvp509-ollama-0.21.1.drv
```

@mroi / @prusnak Would it be possible to either backport an ollama upgrade to 25.11, or otherwise fix on the release branch with something like e9183409c2be80e2cd9d633582fdab543bb8d084?
