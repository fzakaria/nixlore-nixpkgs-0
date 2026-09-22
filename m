From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cosmic-launcher,xdg-desktop-portal-cosmic}: add support for configuring HW accel
Date: Tue, 22 Sep 2026 03:26:30 +0000
Message-ID: <565709.c5770774175@nixpkgs.nixlore.dev>
In-Reply-To: <565709@nixpkgs.nixlore.dev>
References: <565709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565709#issuecomment-5770774175
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default kept `false` as that's the default upstream value. IMHO their rationale for keeping it (it uses VRAM that could be allocated elsewhere, e.g. to a running game) is flawed: the correct solution to this problem is not at the layer they are "fixing" it at and is described [here](https://pixelcluster.dev/VRAM-Mgmt-fixed/) and even then they could be allocating to GTT manually which would allow for keeping the HW accel while not using any fast GPU memory. I personally set it to true and would advise anyone else experiencing stutters to also set it to true.
