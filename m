From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Fri, 03 Jul 2026 07:34:56 +0000
Message-ID: <498040.rc3518223560@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3518223560
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix

DeepGEMM was added as a CUDA-only dependency, so this now needs to point `"DEEPGEMM_SRC_DIR"` to something like this:

```nix
          deepgemm = final.fetchFromGitHub {
            owner = "deepseek-ai";
            repo = "DeepGEMM";
            rev = "891d57b4db1071624b5c8fa0d1e51cb317fa709f";
            hash = "sha256-xbgkpMvh5NXuTk7nXkgPs9Pa91XQaTXRronHnSGPfHM=";
          };
```

Some other changes are needed for the CUDA-build (mainly version bumps), but I'm still looking through those.
