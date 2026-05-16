From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualisation: remove hard-coded virtio-gpu-pci device from aarch machines
Date: Sat, 16 May 2026 21:20:27 +0000
Message-ID: <517012.c4468168393@nixpkgs.nixlore.dev>
In-Reply-To: <517012@nixpkgs.nixlore.dev>
References: <517012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517012#issuecomment-4468168393
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, so the problem is that virtio-gpu-pci doesn't work on aarch64 whatsoever? 🤔

It partially works - it opens a sort of working display that might even be able to display graphics, but if you want to use opengl backend instead, you have to replace that `-device` argument with `virtio-gpu-gl-pci`. Hard-coding one or the other seems arbitrary to me, hence the removal. See also the commit message of the 2nd commit.
