From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Mon, 25 Aug 2025 14:38:44 +0000
Message-ID: <436766.rc2298301226@nixpkgs.nixlore.dev>
In-Reply-To: <436766.rc2298182432@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev> <436766.rc2298182432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#discussion_r2298301226
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lucide/default.nix b/pkgs/data/fonts/lucide/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  fetchurl,
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "lucide";
> +  version = "0.541.0";
> +
> +  src = fetchurl {
> +    url = "https://unpkg.com/lucide-static@${version}/font/Lucide.ttf";

All of the benefits that come from ensuring build reproducibility. We can prevent upstream or malicious third-parties from pushing maliciously altered fonts, we can ensure that their code is valid and compiles on environments outside of their CI, and we help the entire open source community by double-checking build results.
