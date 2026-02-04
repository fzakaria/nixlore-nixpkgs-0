From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:18:07 +0000
Message-ID: <487045.rc2766015905@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.83d394344272@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.83d394344272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766015905
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/python.nix b/pkgs/by-name/mi/millennium/python.nix
> @@ -0,0 +1,32 @@
> [...]
> +symlinkJoin {
> +  pname = "millennium-python";
> +  inherit (python) version;
> +  paths = [ python ];
> +
> +  postBuild = ''
> +    mkdir -p $out/lib
> +    ln -s ${python}/lib/libpython3.11.so.1.0 $out/lib/libpython-3.11.8.so

The symlink creates a very specific version-named file 'libpython-3.11.8.so' but the source is 'libpython3.11.so.1.0'. The hardcoded version '3.11.8' in the filename could become outdated if the Python version changes, and there's a mismatch in naming conventions (.so vs .so.1.0). Consider making the version dynamic or documenting why this specific naming is required by Millennium.
