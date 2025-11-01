From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Sat, 01 Nov 2025 20:29:01 +0000
Message-ID: <457622.rc2483902370@nixpkgs.nixlore.dev>
In-Reply-To: <457622.patch.131456212ed1@nixpkgs.nixlore.dev>
References: <457622@nixpkgs.nixlore.dev> <457622.patch.131456212ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457622#discussion_r2483902370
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

25.05 doesn't have systemd 258 (yet?), so the appropriate solution here would be to reference `android-udev-rules`. However, I don't think backports usually make voluntary edits to the commits?
