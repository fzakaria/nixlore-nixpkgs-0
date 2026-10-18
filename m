From: "9Prestidigitator" <9Prestidigitator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Sun, 18 Oct 2026 20:47:39 +0000
Message-ID: <571548.rc4308670768@nixpkgs.nixlore.dev>
In-Reply-To: <571548.rc4245782330@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev> <571548.rc4245782330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#discussion_r4308670768
X-GitHub-Login: 9Prestidigitator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone3000-bin/package.nix b/pkgs/by-name/to/tone3000-bin/package.nix
> @@ -0,0 +1,254 @@
> [...]
> +        echo "Already at the latest version."
> +        exit 0
> +      fi
> +      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
> +        update-source-version "tone3000-bin" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
> +      done
> +    '';
> +  };

Yea I tested nix-update-script and replaced the custom script with it. It needs explicit `--subpackage` entries for the three sources and `--override-filename` to write the hashes into this package file. I verified this on an isolated copy by deliberately changing all three hashes and confirming the updater restored them.
