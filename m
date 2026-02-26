From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_22: 22.1.0-rc3 -> 22.1.2
Date: Thu, 26 Feb 2026 04:00:44 +0000
Message-ID: <493742.c3963822004@nixpkgs.nixlore.dev>
In-Reply-To: <493742@nixpkgs.nixlore.dev>
References: <493742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493742#issuecomment-3963822004
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is disabling the test fine? It deliberately clears out env and I guess undoes our lit patch to propagate DYLD_LIBRARY_PATH. The regression test was added for a windows specific mistake https://github.com/llvm/llvm-project/pull/158719 .

https://github.com/llvm/llvm-project/blob/8f3dd82a0a1fd3395e903c8b44e2e5f9f2118ff5/llvm/unittests/Support/ProgramTest.cpp#L683-L706

Turning off the test's probably less hassle than carrying a patch to propagate one env var which also breaks the thing it's trying to detect a regression of (empty env var specific failure).
