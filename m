From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Mon, 27 Oct 2025 12:23:07 +0000
Message-ID: <445078.c3451012308@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#issuecomment-3451012308
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that it would be useful to install those headers back, because I guess since v2, downstream projects are expected to use `include/lib3mf/Bindings` and not `include/lib3mf/Common`, because eg.:
```
$ rg include result-dev/include/lib3mf/Bindings/Cpp/*
result-dev/include/lib3mf/Bindings/Cpp/lib3mf_types.hpp
57:#include <stdint.h>

result-dev/include/lib3mf/Bindings/Cpp/lib3mf_abi.hpp
49:#include "lib3mf_types.hpp"

result-dev/include/lib3mf/Bindings/Cpp/lib3mf_implicit.hpp
39:#include "lib3mf_types.hpp"
40:#include "lib3mf_abi.hpp"
44:#include <windows.h>
46:#include <dlfcn.h>
48:#include <array>
49:#include <string>
50:#include <memory>
51:#include <vector>
52:#include <exception>
