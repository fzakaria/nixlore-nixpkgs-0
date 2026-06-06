From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc-unwrapped: fix cross compilation
Date: Sat, 06 Jun 2026 14:25:08 +0000
Message-ID: <515697.c4639182960@nixpkgs.nixlore.dev>
In-Reply-To: <515697@nixpkgs.nixlore.dev>
References: <515697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515697#issuecomment-4639182960
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further investigation tells me that the change-id warning was never breaking the cross compilation, something has changed in the rustc bootstrap steps that causes it to symlink the sysroot of the host compiler (`aarch64-unknown-linux-gnu-rustc`) into it's build directory twice at the same place, causing the build failure. I'm not quite sure how to fix this, it's more than I am able to parse without figuring out the entire bootstrap script, so I'm going to close this for now.
