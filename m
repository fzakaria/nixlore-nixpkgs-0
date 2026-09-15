From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avd-fw: init at 0.1
Date: Tue, 15 Sep 2026 16:27:06 +0000
Message-ID: <560770.c5683991678@nixpkgs.nixlore.dev>
In-Reply-To: <560770@nixpkgs.nixlore.dev>
References: <560770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560770#issuecomment-5683991678
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried that, but if we properly want to set `meta.platforms`, it breaks evaluation, as the firmware part of nixos automatically creates a child derivation somewhere that inherits it's meta.platforms.
> 
> How do you reproduce this? I want to fix this

Have `meta.platforms = [ "arm-none" ];`, `hardware.firmware = [ pkgsCross.arm-embedded.avd-fw ];`, and obviously change this derivation to just build through the cross system, think it's mainly just removing the `pkgsCross.arm-embedded.stdenv.cc`. The resulting nixos config refuses to evaluate.
