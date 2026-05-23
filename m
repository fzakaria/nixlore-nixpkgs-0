From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sat, 23 May 2026 10:10:04 +0000
Message-ID: <523246.rc3292568668@nixpkgs.nixlore.dev>
In-Reply-To: <523246.rc3292517428@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev> <523246.rc3292517428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#discussion_r3292568668
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
> +  buildInputs = lib.optionals stdenv.isLinux [ libsecret ];
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +

Done! I've added [versionCheckHook](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) to `nativeBuildInputs` and verified that it correctly validates the `agy --version` output during the build process, preventing broken releases.
