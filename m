From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sat, 01 Nov 2025 03:30:17 +0000
Message-ID: <457424.c3475673980@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3475673980
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> requisite onnxruntime -> cudart -> nvcc, and I think the last edge didn't used to be there either

`getOutput "include"` v. `getInclude` 🙃 

EDIT: THERE'S STILL MORE
EDIT2: OH! Nvcc's outputs are no longer split 🫠 
EDIT3: Oh, but actually we only ever split out `static`. I think we failed to split out `include` because `nvcc` itself was assuming the merged layout, and we were running into circular references. So the real new behaviour here is cudart trying to propagate `crt/host_config.h` automatically
