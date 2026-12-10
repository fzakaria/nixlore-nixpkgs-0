From: "spacedough" <spacedough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.48 -> 1.58.0
Date: Thu, 10 Dec 2026 17:17:13 +0000
Message-ID: <598993.rc4876191460@nixpkgs.nixlore.dev>
In-Reply-To: <598993.rc4838337412@nixpkgs.nixlore.dev>
References: <598993@nixpkgs.nixlore.dev> <598993.rc4838337412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598993#discussion_r4876191460
X-GitHub-Login: spacedough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix

Done in dee3d497e — removed `extraPkgs`.

Verified against current nixpkgs (which includes #583037): `nix-build -A nuclear` succeeds, `libgpg-error-1.61` is still in the runtime closure via the default FHS environment, and the app launches (stream proxy on `127.0.0.1:9100`, Tauri webview loads its plugins, no crash).

The branch is still based on an older `master`; the removal relies on #583037 already being in `master`, so the merged result is correct.
