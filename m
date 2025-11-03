From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: fix static build
Date: Mon, 03 Nov 2025 13:50:45 +0000
Message-ID: <458084.c3480629816@nixpkgs.nixlore.dev>
In-Reply-To: <458084@nixpkgs.nixlore.dev>
References: <458084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458084#issuecomment-3480629816
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur when we debugged the problem on Friday, the underlying issue strongly looked like an LLVM bug to me: https://github.com/llvm/llvm-project/issues/32805

I.e. when using GNU tooling for linking (which is the case here) then clang generates the wrong set of flags (wrong as in gcc_eh doesn't exist for a GCC that's built with `--disable-shared`).
