From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avd-fw: init at 0.1
Date: Mon, 07 Sep 2026 07:08:59 +0000
Message-ID: <560770.c5566496412@nixpkgs.nixlore.dev>
In-Reply-To: <560770@nixpkgs.nixlore.dev>
References: <560770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560770#issuecomment-5566496412
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a philosophical question but in the past people have said using pkgsCross inside of nixpkgs is not ideal, because it bloats the Hydra evaluation by requiring multiple packagesets to be held in memory at the same time.
> Instead,  you could say this package should be supported only for the arm-embedded platform instead of the aarch64-linux platform, and refer to it in the NixOS config as pkgs.pkgsCross.arm-embedded.avd-fw.
> 

I tried that, but if we properly want to set `meta.platforms`, it breaks evaluation, as the firmware part of nixos automatically creates a child derivation somewhere that inherits it's meta.platforms. If we set meta.platforms to include the linuxes, it tries to evaluate in hydra and creates broken builds that people may be confused by, and if we set it only to "arm-none", the target double for arm-embedded, it cannot be used as a firmware derivation for NixOS.
