From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice-cn: WPS Spreadsheet (et) / Presentation (wpp) / PDF (wpspdf) cannot launch
Date: Sun, 16 Nov 2025 02:56:29 +0000
Message-ID: <459415.c3537494487@nixpkgs.nixlore.dev>
In-Reply-To: <459415@nixpkgs.nixlore.dev>
References: <459415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459415#issuecomment-3537494487
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing, i find that et, wpp and wpspdf cannot be launched directly from the `/nix/store/...-wpsoffice-cn/opt/wps-office/office6`. However, et, wpp, and wpspdf (as well as wps) should be launchable via scripts located in the `/nix/store/...-wpsoffice-cn/bin`. **Specifically, `/nix/store/...-wpsoffice-cn/opt/wps-office/office6/{et,wpp,wpspdf}` can be launched normally by passing the `/prometheus` (when launched via scripts, this parameter is passed by reading the configuration file)**.

Based on the logs, directly launching the et, wpp and wpspdf binaries causes them to restart in fusion mode (i.e., with the `/prometheus` parameter) after reading the configuration file. However, during re-execution, the binaries fail to locate the relevant binaries in the root directory (hardcoded path).

Additionally, passing the `-quickstart` parameter to `/nix/store/...-wpsoffice-cn/bin/{et,wpp,wpspdf}` results in similar errors.

Moreover, passing the `-quickstart` parameter to `/nix/store/...-wpsoffice-cn/bin/wps` also causes startup failure, with related errors from similar hardcoded path issue.
