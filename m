From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/ssh: unable to use libykcs11.so or opensc-pkcs11.so since NixOS 26.05
Date: Wed, 03 Jun 2026 06:02:27 +0000
Message-ID: <526515.c4609552684@nixpkgs.nixlore.dev>
In-Reply-To: <526515@nixpkgs.nixlore.dev>
References: <526515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526515#issuecomment-4609552684
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. Try running in extra verbose mode `-vvv`. The logs indicate that the key was found and SSH wants to offer it. My guess is that it somehow fails to run the askpass helper and thus proceeds with the next key. If `-vvv` doesn't help, try strace to see why that might fail.
