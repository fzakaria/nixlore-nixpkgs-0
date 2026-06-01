From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eigen_5: unknown target install-doc on musl
Date: Mon, 01 Jun 2026 07:59:51 +0000
Message-ID: <526648.c4590639912@nixpkgs.nixlore.dev>
In-Reply-To: <526648@nixpkgs.nixlore.dev>
References: <526648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526648#issuecomment-4590639912
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. It seems that eigen detect cross compilation and deactivate doc generation in that case : https://gitlab.com/libeigen/eigen/-/blob/5.0.1/CMakeLists.txt?ref_type=tags#L77

Can you try with `cmakeFlags = [(lib.cmakeBool "EIGEN_BUILD_DOC" true)];`, to see if that fix your use case ?
