From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: fix cuda build
Date: Sun, 25 Jan 2026 01:09:31 +0000
Message-ID: <483507.c3795789072@nixpkgs.nixlore.dev>
In-Reply-To: <483507@nixpkgs.nixlore.dev>
References: <483507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483507#issuecomment-3795789072
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i got it working by patching cuda 

```
       cuda_nvcc = prevCuda.cuda_nvcc.overrideAttrs (old: {
          postInstall = (old.postInstall or "") + ''
            for f in $(find $out -name math_functions.h); do
              sed -i -E "s/(\b(sinpi|cospi|rsqrt)\s*\(\s*double\s*x\s*\))\s*;/\1 noexcept (true);/g" "$f"
              sed -i -E "s/(\b(sinpi|cospi|rsqrt)f\s*\(\s*float\s*x\s*\))\s*;/\1 noexcept (true);/g" "$f"
            done
          '';
        });
        cuda_crt = if prevCuda ? cuda_crt then prevCuda.cuda_crt.overrideAttrs (old: {
          postInstall = (old.postInstall or "") + ''
            for f in $(find $out -name math_functions.h); do
              sed -i -E "s/(\b(sinpi|cospi|rsqrt)\s*\(\s*double\s*x\s*\))\s*;/\1 noexcept (true);/g" "$f"
              sed -i -E "s/(\b(sinpi|cospi|rsqrt)f\s*\(\s*float\s*x\s*\))\s*;/\1 noexcept (true);/g" "$f"
            done
          '';
```

maybe there are upstream fixes ?
