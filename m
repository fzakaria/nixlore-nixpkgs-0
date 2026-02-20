From: "Eoghanmc22" <Eoghanmc22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Fri, 20 Feb 2026 00:55:20 +0000
Message-ID: <487987.c3930978107@nixpkgs.nixlore.dev>
In-Reply-To: <487987@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#issuecomment-3930978107
X-GitHub-Login: Eoghanmc22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to run a quant of Qwen3-Omni for example `vllm serve cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit`

I also tried running other models (eg Qwen/Qwen3-8B, openai/gpt-oss-20b), and i got a very generic error:
RuntimeError: Engine core initialization failed. See root cause above. Failed core proc(s): {}

the stack trace it provided did not indicate any specific problem as far as i could tell.

I have the package installed as follows:
```
  environment.systemPackages = with pkgs; [
    (
      let
        pkgs-vllm = import nixpkgs-vllm {
          inherit system;
          config.rocmSupport = true;
        };
      in
        pkgs-vllm.vllm
    )
  ];
```

where `nixpkgs-vllm` comes from the flake input `nixpkgs-vllm.url = "github:conroy-cheers/nixpkgs/vllm-rocm";`
