From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_stdenv.mkDerivation:_support_mainProgram_as_a_t?= =?utf-8?q?op=E2=80=90level_attribute?=
Date: Thu, 28 Aug 2025 23:20:03 +0000
Message-ID: <430810.rc2308761174@nixpkgs.nixlore.dev>
In-Reply-To: <430810.patch.8e872ab26723@nixpkgs.nixlore.dev>
References: <430810@nixpkgs.nixlore.dev> <430810.patch.8e872ab26723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430810#discussion_r2308761174
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -605,6 +605,14 @@ let
>        ]
>        ++ optional (hasOutput "man") "man";
>      }
> +    // optionalAttrs (attrs ? mainProgram) {

We should pull the same trick as https://github.com/NixOS/nixpkgs/pull/430969 here too.
