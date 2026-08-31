From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 7.2-rc7 -> 7.3-rc1
Date: Mon, 31 Aug 2026 10:55:55 +0000
Message-ID: <558246.c5477332906@nixpkgs.nixlore.dev>
In-Reply-To: <558246@nixpkgs.nixlore.dev>
References: <558246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558246#issuecomment-5477332906
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CONFIG_IMA_INIT_LATE_SYNC

It's an option to delay the initialization of IMA when TPM2 takes way too much time to initialize (or requires a dependency further in the kernel initialization logic). This is particularly meaningful for certain ARM devices wrt to ARM FF-A. I'd say keep it to `n` until someone needs it, it's not a general purpose option and it requires some careful consideration of the IMA model if you want to measure things like files in the initramfs "in time".
