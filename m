From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: restrict default pie patch to known good GOARCH
Date: Thu, 09 Oct 2025 15:28:16 +0000
Message-ID: <449995.rc2417137380@nixpkgs.nixlore.dev>
In-Reply-To: <449995.rc2416737037@nixpkgs.nixlore.dev>
References: <449995@nixpkgs.nixlore.dev> <449995.rc2416737037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449995#discussion_r2417137380
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
> @@ -24,6 +24,26 @@ let
> [...]
> +
> +  # pie by default tries to only enable pie when it's supported
> +  # using BuildModeSupported(…, "pie", …); this check isn't fully reliable
> +  # for pkgsi686Linux.go it fails in bootstrapping with
> +  # default PIE binary requires external (cgo) linking, but cgo is not enabled
> +  # despite CGO_ENABLED=1
> +  # to be safe we will restrict applying this patch to a smaller
> +  # set of known tested values

Partially applied, added a new starting sentence.
