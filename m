From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Mon, 24 Aug 2026 18:50:02 +0000
Message-ID: <548099.rc3846477502@nixpkgs.nixlore.dev>
In-Reply-To: <548099.rc3837444586@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.rc3837444586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3846477502
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +  libayatana-appindicator,
> +  wrapGAppsHook3,
> +  runtime ? "cef",
> +}:
> +
> +assert lib.assertOneOf "runtime" runtime [
> +  "cef"
> +  "wry"

I do agree it is added complexity, and it is also more effort to always test both wry and cef.
This should just always use the default that sable uses.
I have added a short comment to explain the situation.
