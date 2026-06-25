From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: keep nspawn notify socket drained after boot
Date: Thu, 25 Jun 2026 15:07:40 +0000
Message-ID: <533429.rc3475454203@nixpkgs.nixlore.dev>
In-Reply-To: <533429.patch.4a9210e1ec3e@nixpkgs.nixlore.dev>
References: <533429@nixpkgs.nixlore.dev> <533429.patch.4a9210e1ec3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533429#discussion_r3475454203
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nspawn-daemon-reexec-dbus.nix b/nixos/tests/nspawn-daemon-reexec-dbus.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +      BUS_BROKEN = re.compile(
> +          r"Transport endpoint is not connected|Failed to connect to bus"
> +      )
> +
> +      # Before the fix a bare re-exec loop wedged within a couple dozen
> +      # iterations; 40 keeps the test bounded while reliably surfacing it.
> +      REEXECS = 40

This literally breaks the 10th time every single time.
I think it's really weird to pretend this is something racy when it seemingly isn't.
