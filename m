From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: opt out of telemetry by default
Date: Tue, 24 Nov 2026 18:35:31 +0000
Message-ID: <592653.rc4684753801@nixpkgs.nixlore.dev>
In-Reply-To: <592653.patch.012c675ecf52@nixpkgs.nixlore.dev>
References: <592653@nixpkgs.nixlore.dev> <592653.patch.012c675ecf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592653#discussion_r4684753801
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -65,6 +65,13 @@ let
> [...]
>        (lib.getExe cloudflared)
>      ]
> +    # Upstream has no setting to turn telemetry off, so opt out by default.
> +    # https://github.com/pingdotgg/t3code/issues/1397
> +    ++ [
> +      "--set-default"
> +      "T3CODE_TELEMETRY_ENABLED"
> +      "false"

```suggestion
      enableTelemetry
```
Let's add it as a parameter to package with default `false`
