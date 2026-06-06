From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Sat, 06 Jun 2026 05:40:59 +0000
Message-ID: <441904.rc3366747888@nixpkgs.nixlore.dev>
In-Reply-To: <441904.rc3365428981@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev> <441904.rc3365428981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#discussion_r3366747888
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsertrix-crawler/package.nix b/pkgs/by-name/br/browsertrix-crawler/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +          x11vnc
> +          xvfb
> +        ]
> +      } \
> +      --set BROWSER_BIN ${lib.getExe google-chrome} \
> +      --set BROWSER_VERSION ${google-chrome.version} \
> +      --set-default GEOMETRY "1360x1020x16" \
> +      --set-default VNC_PASS "vncpassw0rd!" \

This environment variable is not used for any kind of security as far as I can tell. For example, the process has an endpoint that returns this value when asked: [link](https://github.com/webrecorder/browsertrix-crawler/blob/14bfa1fb6110fc952302c058b56f5d1a3027cc8d/src/create-login-profile.ts#L603). This placeholder is also used [in the Dockerfile](https://github.com/webrecorder/browsertrix-crawler/blob/14bfa1fb6110fc952302c058b56f5d1a3027cc8d/Dockerfile#L18).

If there is the possibility that this is an issue, I can create a wrapper script that generates a cryptographically secure VNC password for each invocation, as it just needs to match.
