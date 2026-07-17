From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipu7: init
Date: Fri, 17 Jul 2026 06:58:30 +0000
Message-ID: <542085.rc3601034547@nixpkgs.nixlore.dev>
In-Reply-To: <542085.patch.06fd127f0293@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev> <542085.patch.06fd127f0293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085#discussion_r3601034547
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipu7x-camera-hal/package.nix b/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    libtool
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    libdrm
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace src/platformdata/JsonParserBase.h \

```diff
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set (CMAKE_CXX_STANDARD 11)' \
+                     'set (CMAKE_CXX_STANDARD 17)'
```
