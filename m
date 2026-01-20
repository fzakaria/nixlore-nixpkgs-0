From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages: fix darwin test failures
Date: Tue, 20 Jan 2026 13:09:00 +0000
Message-ID: <481916.rc2708288811@nixpkgs.nixlore.dev>
In-Reply-To: <481916.patch.6737f647197f@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev> <481916.patch.6737f647197f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916#discussion_r2708288811
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/darwin-timezone-absent.patch b/pkgs/development/python-modules/pyarrow/darwin-timezone-absent.patch
> @@ -0,0 +1,36 @@
> [...]
> + 
> +         from pyarrow import orc
> +@@ -160,6 +161,8 @@
> +         except Exception as e:
> +             assert "time zone database" in str(e).lower(), e
> +         else:
> ++            if sys.platform == "darwin":
> ++                sys.exit(0)

No need to make check whether `sys.platform` is darwin as you are applying this patch only when `stdenv.hostPlatform.isDarwin` is `true`.
