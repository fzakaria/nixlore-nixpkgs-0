From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/etc/overlay: `mode` results in `fifo` pipes instead of files
Date: Thu, 20 Nov 2025 12:12:53 +0000
Message-ID: <462972.c3557702705@nixpkgs.nixlore.dev>
In-Reply-To: <462972@nixpkgs.nixlore.dev>
References: <462972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462972#issuecomment-3557702705
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so, I just had a look, and what we put in the composefs file is the concatenation of the filetype and the mode. The filetype for a pipe is `1`, and the filetype for a regular file is `10`, so if you don't add the `0` in the beginning, the `0` in the filetype `10` gets interpreted as the first digit of the mode, and we're left with filetype `1`, a pipe...

So we need to make sure that we always use 4 digits for the mode before we add the filetype to it. I'll try to get a PR out today, thanks for opening the issue!
