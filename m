From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vicinae: init at 0.15.5
Date: Thu, 23 Oct 2025 06:28:59 +0000
Message-ID: <451675.rc2454055066@nixpkgs.nixlore.dev>
In-Reply-To: <451675.patch.c3de6560800c@nixpkgs.nixlore.dev>
References: <451675@nixpkgs.nixlore.dev> <451675.patch.c3de6560800c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451675#discussion_r2454055066
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +    exec node /build/source/vicinae-upstream/typescript/api/node_modules/.bin/protoc-gen-ts_proto
> +  '';
> +  extensionManagerDeps = fetchNpmDeps {
> +    src = "${_src}/typescript/extension-manager";
> +    hash = "sha256-TCT7uZRZn4rsLA/z2yLeK5Bt4DJPmdSC4zkmuCxTtc8=";
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {

Can we use buildNpmPackage for this?

Not sure if it will work (I could be wrong though)
