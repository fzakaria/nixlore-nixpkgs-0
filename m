From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cuda-bindings: init at 12.8.0
Date: Fri, 23 Jan 2026 08:30:47 +0000
Message-ID: <482638.c3789041346@nixpkgs.nixlore.dev>
In-Reply-To: <482638@nixpkgs.nixlore.dev>
References: <482638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482638#issuecomment-3789041346
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As you said in the torch PR, it already works with CUDA without cuda-bindings, is this actually required?

The simple test I ran didn't seem to require it, however `cuda-bindings` is listed as a torch dependency:
```
❯ cat result/lib/python3.13/site-packages/torch-2.10.0+cu128.dist-info/METADATA | grep cuda-bindings
Requires-Dist: cuda-bindings==12.9.4; platform_system == "Linux"
```
I confirmed this by installing `torch==2.10.0` in a venv. It does come with `cuda-bindings`.
