From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Fri, 13 Sep 2024 20:21:37 +0000
Message-ID: <341215.c2350094818@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#issuecomment-2350094818
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, any systemd services brought in by the module need to have their Install sections duplicated in Nix code. (notably, wantedBy.)

Yeah, of course, this is just a rough draft of how it should look, nothing work in this nixos module yet.

BTW, qubesd has non-critical crash on service stop when using python 3.11 due to new python features being used (https://github.com/QubesOS/qubes-core-admin/commit/23be00ccf4c8c39fdaef908170aa37f2e3c3790a), and I can't upgrade it to 3.12 because of meson regression in Xen, do you have idea on how to fix that? https://github.com/NixOS/nixpkgs/issues/253751
Should have specified that this problem only affects Xen, qubes packages are building with python 3.12 just fine by itself.
