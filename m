From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluffychat: 2.0.0 -> 2.1.1
Date: Thu, 18 Sep 2025 18:35:23 +0000
Message-ID: <444085.rc2360677442@nixpkgs.nixlore.dev>
In-Reply-To: <444085.patch.c8f9551e41e2@nixpkgs.nixlore.dev>
References: <444085@nixpkgs.nixlore.dev> <444085.patch.c8f9551e41e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444085#discussion_r2360677442
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -84,6 +89,13 @@ flutter332.buildFlutterApplication (
>        })
>      ];
>  
> +    preBuild = ''

1. This doesn't work, seems that it gets blown away when build starts?
2. [`CMakeLists.txt`](https://github.com/flutter-webrtc/flutter-webrtc/blob/main/third_party/CMakeLists.txt) checks for the existence of this zip and downloads it if it's not there.
3. Then it extracts it.

I'm not sure how to get around this, maybe I need to patch the CMakeLists.txt to reference the file elsewhere?
