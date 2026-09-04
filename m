From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: simplify imaginary configuration
Date: Fri, 04 Sep 2026 19:52:10 +0000
Message-ID: <556974.rc3937457802@nixpkgs.nixlore.dev>
In-Reply-To: <556974.patch.1ebcbf6142e4@nixpkgs.nixlore.dev>
References: <556974@nixpkgs.nixlore.dev> <556974.patch.1ebcbf6142e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556974#discussion_r3937457802
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1624,16 +1638,12 @@ in
> [...]
> -                "OC\\Preview\\Imaginary"
> -                "OC\\Preview\\ImaginaryPDF"
> -                "OC\\Preview\\Krita"
> -                "OC\\Preview\\MarkDown"
> -                "OC\\Preview\\TXT"
> -                "OC\\Preview\\OpenDocument"
> -              ];
> +              enabledPreviewProviders = lib.mkOptionDefault (

I would like to see a new test that makes sure the imaginary providers are actually used, when this option is used. I'm not entirely sure how Nextcloud handles the config option when it is used this way.
