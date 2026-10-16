From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: add script for detecting vendored Chromium versions
Date: Fri, 16 Oct 2026 00:08:02 +0000
Message-ID: <559232.rc4289530350@nixpkgs.nixlore.dev>
In-Reply-To: <559232.rc4277795329@nixpkgs.nixlore.dev>
References: <559232@nixpkgs.nixlore.dev> <559232.rc4277795329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559232#discussion_r4289530350
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/get-vendored-chromium.py b/maintainers/scripts/get-vendored-chromium.py
> @@ -0,0 +1,187 @@
> [...]
> +# User-agent line. Most reliable method of getting the Electron version
> +ELECTRON_VERSION_DETECT = re.compile(rb"Electron/[0-9]*\.[0-9]*\.[0-9]*")
> +
> +# Chrome user-agent version regex
> +CEF_VERSION_DETECT = re.compile(rb"Chrome/[0-9]*\.[0-9]*\.[0-9]*(\.[0-9]*)?")
> +
> +nix_env = os.environ.copy()
> +nix_env["NIXPKGS_ALLOW_UNFREE"] = "1"

This specific purpose is not communicated by the script name, its code or its behavior. (Except this line?)

But assuming it's only for determining insecure packages. And you use this script to detect those that need insecure mark. Can this script be also used to detect the reverse of it - whether a package now bundles a secure version of electron and hence could be marked secure again?
