From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Tue, 04 Nov 2025 22:34:00 +0000
Message-ID: <457622.rc2492221744@nixpkgs.nixlore.dev>
In-Reply-To: <457622.rc2483902370@nixpkgs.nixlore.dev>
References: <457622@nixpkgs.nixlore.dev> <457622.rc2483902370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457622#discussion_r2492221744
X-GitHub-Login: shymega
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

I'll leave it up to you to decide I think, as I have no particular preference in terms of backporting to 25.05.

[This](https://github.com/bkerler/mtkclient/pull/1576) was my PR to `mtkclient`, but it needs updating to use `nixpkgs-unstable`; not sure how you want to tackle that - do you want me to submit a patch to update the `nixpkgs` input...?
