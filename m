From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Tue, 17 Feb 2026 18:56:19 +0000
Message-ID: <491344.rc2818583284@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc2818173214@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc2818173214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r2818583284
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vortex.nix b/nixos/modules/programs/vortex.nix

I can definitely appreciate that perspective. My concern is mainly about module scope and long-term cost/benefit.

Modules that do little beyond installing a package are typically viewed as low value vs their maintenance and evaluation overhead.

> don't see the harm in it also being a NixOS module

Agreed — it's not about harm, but justification. We generally look for clear system-level behaviour before introducing a NixOS module.

> this subsystem is made for cases where Vortex is installed at the system level

I'm not fully convinced that system-level installation alone warrants system-level configuration of runtime/data directories. Vortex still _runs_ per-user even when installed system-wide. If it ran as a shared system service, that would be a stronger case for configuring its directories.
