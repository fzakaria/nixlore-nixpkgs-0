From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: add script for detecting vendored Chromium versions
Date: Fri, 16 Oct 2026 00:12:34 +0000
Message-ID: <559232.rc4289554924@nixpkgs.nixlore.dev>
In-Reply-To: <559232.rc4277795329@nixpkgs.nixlore.dev>
References: <559232@nixpkgs.nixlore.dev> <559232.rc4277795329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559232#discussion_r4289554924
X-GitHub-Login: RossSmyth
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

Sure. But making something secure again requires manual effort by a maintainer, so I don't see that as particularly valuable to be able to automatically tell if something is secure again.
