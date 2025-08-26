From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMozillaMach: use system onnxruntime, make profiling phase cheaper, prune patches
Date: Tue, 26 Aug 2025 09:32:41 +0000
Message-ID: <436667.c3223380715@nixpkgs.nixlore.dev>
In-Reply-To: <436667@nixpkgs.nixlore.dev>
References: <436667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436667#issuecomment-3223380715
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the increase of runtime closure is now blocking the big channels (unstable + 25.05) 😢 

Quick glance at 25.05: we had 3.82 GiB on the last success, now it would be 4.22 GiB (compressed graphical x86 ISO file, on 25.05).  Hydra example: https://hydra.nixos.org/build/306040990

EDIT: of course, one of the options is to just increase the limit again, though 4 GiB is kind-of a psychological barrier for me.  I mean, the gnome ISO was around 2.5 GiB this Spring.  I know we put many more features into it now (two kernels, gnome + KDE), but it still feels like a lot.

I now reconfirmed that just PR https://github.com/NixOS/nixpkgs/pull/436819 adds 400 MiB by itself to the compressed ISO.
