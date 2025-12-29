From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot-resolver: skip config validation when cross-compiling
Date: Mon, 29 Dec 2025 19:38:48 +0000
Message-ID: <474509.c3697344464@nixpkgs.nixlore.dev>
In-Reply-To: <474509@nixpkgs.nixlore.dev>
References: <474509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474509#issuecomment-3697344464
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't get how the callPackage part helps here

This makes it such that `json2yaml` works on the build platform without having to do `nativeBuildInputs = [ pkgs.buildPackages.remarshal_0_17 ]`. Not strictly required, but it makes writing the "build recipe" more like how it would be done in its own file, and harder to screw up in the cross compilation case.

> I'm a bit sad that .meta.maintainers haven't been pinged

Totally understand, I apologize! Is there anything you'd like to see done differently here? I'm happy to make another PR with any changes.
