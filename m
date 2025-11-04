From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Tue, 04 Nov 2025 21:53:56 +0000
Message-ID: <457622.rc2492147956@nixpkgs.nixlore.dev>
In-Reply-To: <457622.rc2483902370@nixpkgs.nixlore.dev>
References: <457622@nixpkgs.nixlore.dev> <457622.rc2483902370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457622#discussion_r2492147956
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pyusb
> +    shiboken6
> +  ];
> +
> +  pythonImportsCheck = [ "mtkclient" ];
> +
> +  # Note: No need to install mtkclient udev rules, 50-android.rules is covered by
> +  #       systemd 258 or newer and 51-edl.rules only applies to Qualcomm (i.e. not MTK).

In the grand scheme of things the comment probably doesn't matter too much. We probably aren't going to make `mtkclient` depend on `android-udev-rules` just for the release branch, so the end result for what users have to do doesn't change, they have to include that package in their configuration manually anyway.

In my opinion we could merge this into 25.05 as-is just fine. That said, I *do* have my reservations about upstream flakes that rely on the downstream nixpkgs definition, so I don't quite agree with the motivation for backporting in itself.
