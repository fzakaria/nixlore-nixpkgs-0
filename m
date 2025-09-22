From: "gunbux" <gunbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx-loader: init scx-loader at 1.0.16
Date: Mon, 22 Sep 2025 15:07:56 +0000
Message-ID: <445224.c3319627379@nixpkgs.nixlore.dev>
In-Reply-To: <445224@nixpkgs.nixlore.dev>
References: <445224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445224#issuecomment-3319627379
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> R.e. scx_loader, I'm partially in the loop here, but why doesn't it support C schedulers? Doesn't it simply run a configured binary?

Looking at the code [here](https://github.com/sched-ext/scx/blob/2d9839cb2675c95e8470760f3089cd21a98de797/tools/scx_loader/src/lib.rs#L22), seems like it's just an enum, if we do care about supporting C schedulers, updating the enum is an option?

> To be honest I deliberately ignored this binary as on NixOS we could do pretty much everything already.

Personally for me, being able to have different modes with preconfigured flags and arguments would be quite convenient working out of different laptops. That, plus the ability to switch schedulers without privilege, personally feel like enough additional convenience features to justify a separate module. But I would think the current module would satisfy most users for sure.
