From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Fri, 05 Jun 2026 21:15:23 +0000
Message-ID: <441904.rc3365428981@nixpkgs.nixlore.dev>
In-Reply-To: <441904.patch.d6fa94697cca@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev> <441904.patch.d6fa94697cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#discussion_r3365428981
X-GitHub-Login: nick-linux8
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

I'm not sure if hardcoding a default password is so good does it auto prompt for a change? If this is required and still exploitable let's add that to the meta or add in a throw to ensure it is known
