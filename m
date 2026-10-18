From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bezel: init at 1.0.0
Date: Sun, 18 Oct 2026 11:43:11 +0000
Message-ID: <572577.rc4306881910@nixpkgs.nixlore.dev>
In-Reply-To: <572577.patch.707a850c5391@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev> <572577.patch.707a850c5391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577#discussion_r4306881910
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  cargoHash = "sha256-pClznWnPGJyP2j4Pn8M7dwtBgUXrA42GYvT54YSzXWE=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ udev ];
> +
> +  postPatch = ''
> +    substituteInPlace src/dispatcher.rs \
> +      --replace-fail '"sh"' '"${runtimeShell}"' \

Having been caught out by this myself recently (see 945c71b6e5d32f15db9c075c2798bc9d9247a31f): are you confident that the difference in behaviour between `sh` and `bash` isn't going to cause a problem?  If the upstream code uses `sh` explicitly, I'd be inclined to replace this with `lib.getExe' runtimeShellPackage "sh"` to minimise the risk of unexpected behaviour changes if the upstream package starts to rely on the different behaviour even if it doesn't at the moment.
