From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vllm: 0.26.0 -> 0.28.0
Date: Sun, 09 Aug 2026 09:36:25 +0000
Message-ID: <549327.c5230836492@nixpkgs.nixlore.dev>
In-Reply-To: <549327@nixpkgs.nixlore.dev>
References: <549327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549327#issuecomment-5230836492
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
python3.13-vllm>   error: could not find git for clone of tml_fa4-populate`
```
This now needs:
```nix
      TMLFA4 = final.fetchFromGitHub {
        owner = "vllm-project";
        repo = "tml-fa4";
        rev = "b206834606ed5b5f21f8eed6b0683f528ea9cf7d";
        hash = "sha256-LDA5bW4Bf5+w41K9aJ5flz372hy+Ukm//RT55L7nbbU=";
      };
      cmakeFlags = [ ... (final'.lib.cmakeFeature "TML_FA4_SRC_DIR" "${lib.getDev TMLFA4}") ];
```

```
python3.13-vllm> Checking runtime dependencies for vllm-0.26.0-cp313-cp313-linux_aarch64.whl
python3.13-vllm>   - pynvvideocodec not installed
python3.13-vllm>   - nvtx not installed
```
Needs these two added to `pythonRemoveDeps`.

Compiles fine for me with CUDA enabled besides that!
