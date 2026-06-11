From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] togl, libtogl: init at 0.5.0
Date: Thu, 11 Jun 2026 17:05:25 +0000
Message-ID: <526149.rc3397744909@nixpkgs.nixlore.dev>
In-Reply-To: <526149.patch.51475011544a@nixpkgs.nixlore.dev>
References: <526149@nixpkgs.nixlore.dev> <526149.patch.51475011544a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526149#discussion_r3397744909
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtogl/package.nix b/pkgs/by-name/li/libtogl/package.nix

Since `togl` doesn't directly depend on `libtogl`, this would be a leaf library package, which doesn't make much sense. You *could* make the togl package have multiple outputs, that seems more logical. `outputs = [ "out" "lib" "dev" ];` in `pkgs/by-name/to/togl/package.nix` I think. I think that also solves your "I need to move around a couple files manually" problem...
