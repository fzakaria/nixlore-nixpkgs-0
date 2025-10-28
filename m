From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: init at 24.1.10
Date: Tue, 28 Oct 2025 12:58:09 +0000
Message-ID: <453532.rc2469484878@nixpkgs.nixlore.dev>
In-Reply-To: <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev> <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532#discussion_r2469484878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltspice/ltspice.sh b/pkgs/by-name/lt/ltspice/ltspice.sh
> @@ -0,0 +1,21 @@
> [...]
> +if [ ! -f "$CONFIG_DIR/LTspice.ini" ]; then
> +   # disable sending telemetry
> +   echo -e "[Options]\nCaptureAnalytics=false" > "$CONFIG_DIR/LTspice.ini"
> +fi
> +
> +WINEPREFIX=${WINEPREFIX-"${XDG_DATA_HOME-"$HOME/.local/share"}"/ltspice}
> +if [ ! -d $WINEPREFIX ]; then
> +   mkdir -p $WINEPREFIX

```suggestion
WINEPREFIX="${WINEPREFIX-"${XDG_DATA_HOME-"$HOME/.local/share"}"/ltspice}"
if [[ ! -d $WINEPREFIX ]]; then
   mkdir -p "$WINEPREFIX"
```
