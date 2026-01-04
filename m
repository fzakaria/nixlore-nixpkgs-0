From: "darkyzhou" <darkyzhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable CPU_HAS_LBT on loongarch64
Date: Sun, 04 Jan 2026 13:33:48 +0000
Message-ID: <476767.c3708092168@nixpkgs.nixlore.dev>
In-Reply-To: <476767@nixpkgs.nixlore.dev>
References: <476767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476767#issuecomment-3708092168
X-GitHub-Login: darkyzhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. After talking with some LoongArch developers I can confirm that the kernel itself probes for LBT before it ever executes the extension instructions. User-space programs that rely on LBT are also expected to do their own runtime detection. So I think turning the flag on by default is a reasonable default.
