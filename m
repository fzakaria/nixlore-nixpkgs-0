From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: wrapper drops TZDIR causing applications to fail to parse time zone
Date: Tue, 02 Jun 2026 19:04:12 +0000
Message-ID: <526193.c4606116280@nixpkgs.nixlore.dev>
In-Reply-To: <526193@nixpkgs.nixlore.dev>
References: <526193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526193#issuecomment-4606116280
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty confident this is unrelated to when cap_sys_nice is dropped. TZDIR [is dropped in wrapper.c](https://github.com/NixOS/nixpkgs/blob/8e0bf15ad409d025e84f8e55c5c0ee284c41141c/nixos/modules/security/wrappers/wrapper.c#L193) before Hyprland is executed, and I've confirmed that re-setting it with `hl.env("TZDIR", "/etc/zoneinfo")` fixes the time zone issue I had.
