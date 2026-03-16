From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: use -static-pie rather than -static
Date: Mon, 16 Mar 2026 10:07:01 +0000
Message-ID: <500172.c4066531957@nixpkgs.nixlore.dev>
In-Reply-To: <500172@nixpkgs.nixlore.dev>
References: <500172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500172#issuecomment-4066531957
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, clang handles this differently, when both `static` and `-static-pie` are given, it's internal `getStatic` function returns false: https://clang.llvm.org/doxygen/Gnu_8cpp_source.html#l00222

And the driver selects `rcrt1.o` (https://clang.llvm.org/doxygen/Gnu_8cpp_source.html#l00387) and `crtbeginS.o` (https://clang.llvm.org/doxygen/Gnu_8cpp_source.html#l00421)
