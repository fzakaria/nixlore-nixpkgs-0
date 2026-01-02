From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dfu-programmer: 0.7.2 -> 1.1.0
Date: Fri, 02 Jan 2026 21:52:16 +0000
Message-ID: <476376.rc2658449853@nixpkgs.nixlore.dev>
In-Reply-To: <476376.patch.2772a883a964@nixpkgs.nixlore.dev>
References: <476376@nixpkgs.nixlore.dev> <476376.patch.2772a883a964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476376#discussion_r2658449853
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfu-programmer/package.nix b/pkgs/by-name/df/dfu-programmer/package.nix
> @@ -1,29 +1,47 @@
> [...]
> +
> +  # No build configured in source, automake requires ChangeLog to exist
> +  preAutoreconf = ''
> +    touch ChangeLog
> +  '';
> +
> +  postPatch = ''
> +        patchShebangs .

formatter is flagging this. dedent the patchShebangs line
