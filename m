From: "Elias-Graf" <Elias-Graf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-vpn-client: init at version 3.0.0 & NixOS module
Date: Wed, 22 Apr 2026 20:21:53 +0000
Message-ID: <511518.rc3126695011@nixpkgs.nixlore.dev>
In-Reply-To: <511518.patch.464c43b291f1@nixpkgs.nixlore.dev>
References: <511518@nixpkgs.nixlore.dev> <511518.patch.464c43b291f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511518#discussion_r3126695011
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-vpn-client-unwrapped/package.nix b/pkgs/by-name/az/azure-vpn-client-unwrapped/package.nix

Ideally this package would be wrapped in something like bubblewrap or libredirect, but I could get neither to work. Either because of the requirement for elevated capabilities (security wrapper [`cap_net_admin`]), or because it seems like flutter bypasses libredirect (I think). I've resorted to just placing the (certificate) files in the file system, like the program expects.
