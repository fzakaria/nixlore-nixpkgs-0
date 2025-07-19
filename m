From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.12.4 -> 10.13.1
Date: Sat, 19 Jul 2025 08:49:58 +0000
Message-ID: <425610.c3092179280@nixpkgs.nixlore.dev>
In-Reply-To: <425610@nixpkgs.nixlore.dev>
References: <425610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425610#issuecomment-3092179280
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From CI artifacts I gathered the packages and ran `nom build -f . authelia bash-language-server fedistar froide-govplan froide gitify heroic-unwrapped heroic home-assistant-custom-lovelace-modules.custom-sidebar homepage-dashboard legcord memos moonlight n8n openlist paperless-ngx pnpm pnpm_10 podman-desktop python312Packages.django-filingcabinet python312Packages.froide python313Packages.django-filingcabinet python313Packages.froide renovate signal-desktop splayer teleport teleport_16 teleport_17 typespec vencord-web-extension vencord vesktop webcord-vencord youtube-music zipline --keep-going` on 2050d9646d14a5e217a2d410ae1b28aa45eebc2c

Direct failures:
- `bash-language-server` ([fixed](https://github.com/NixOS/nixpkgs/pull/426372))
- `zipline` (looks like a new PNPM bug, `ERR_PNPM_NO_OFFLINE_TARBALL`)
- `typespec` (looks like a new PNPM bug, `ERR_PNPM_NO_OFFLINE_TARBALL`)
- `renovate` (looks like a new PNPM bug, `ERR_PNPM_NO_OFFLINE_TARBALL`)
- `libjxl` (most likely unrelated, only applies to modified version in `playwright-webkit`, [fix](https://github.com/NixOS/nixpkgs/pull/425767), [fix (merged)](https://github.com/NixOS/nixpkgs/pull/427631))

Dependency failures due to `libjxl`:
- `froide`
- `froide-govplan`
- `python312Packages.django-filingcabinet`
- `python313Packages.django-filingcabinet`
