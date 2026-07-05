From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] silicate: init at 1.1
Date: Sun, 05 Jul 2026 07:11:54 +0000
Message-ID: <538593.rc3524461689@nixpkgs.nixlore.dev>
In-Reply-To: <538593.patch.ef69af4b16c5@nixpkgs.nixlore.dev>
References: <538593@nixpkgs.nixlore.dev> <538593.patch.ef69af4b16c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538593#discussion_r3524461689
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/silicate/default.nix b/pkgs/tools/security/silicate/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    description = "Simple password manager built for speed";
> +    homepage = "https://silicate.maariz.org";
> +    license = licenses.gpl3;

`licenses.gpl3` is marked deprecated in `lib/licenses/licenses.nix` (it corresponds to the deprecated SPDX id `GPL-3.0`). Upstream declares `GPL-3.0-or-later`, so this should use `licenses.gpl3Plus` instead.
