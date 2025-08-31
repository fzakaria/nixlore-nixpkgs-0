From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: refactor x86_64-linux to use official sources, add update script
Date: Sun, 31 Aug 2025 23:14:23 +0000
Message-ID: <438810.rc2312668090@nixpkgs.nixlore.dev>
In-Reply-To: <438810.patch.ecec1b741169@nixpkgs.nixlore.dev>
References: <438810@nixpkgs.nixlore.dev> <438810.patch.ecec1b741169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438810#discussion_r2312668090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/update-x86_64.py b/pkgs/by-name/wi/widevine-cdm/update-x86_64.py
> @@ -0,0 +1,148 @@
> [...]
> +
> +from __future__ import annotations
> +import sys, os, json, base64, re, subprocess, shutil, argparse, urllib.request, time
> +from typing import Dict, Optional, Tuple
> +
> +DEFAULT_JSON = "https://raw.githubusercontent.com/mozilla/gecko-dev/master/toolkit/content/gmp-sources/widevinecdm.json"
> +ARCH_PATTERNS = {
> +    "linux_x86_64": ["Linux_x86_64-gcc3", "Linux_x86_64", "linux_x86_64"], # trying to predict the future rn...

We should not try to predict the future if we cannot...
