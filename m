From: "jeff84" <jeff84@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whisper-cpp: ROCm/HIP GPU never used at runtime
Date: Sun, 09 Aug 2026 09:14:37 +0000
Message-ID: <548188.c5230755013@nixpkgs.nixlore.dev>
In-Reply-To: <548188@nixpkgs.nixlore.dev>
References: <548188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548188#issuecomment-5230755013
X-GitHub-Login: jeff84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the issue. This override fixed it for me

```nix
pkgs.pkgsRocm.whisper-cpp.overrideAttrs (old: {
  cmakeFlags = (old.cmakeFlags or [ ]) ++ [
    "-DGGML_HIP=ON"
    "-DAMDGPU_TARGETS=gfx1150"   # adjust to your target arch(es)
  ];
})
```
