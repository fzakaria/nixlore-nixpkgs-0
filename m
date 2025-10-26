From: "backtail" <backtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knobkraft-orm: init at 2.7.1
Date: Sun, 26 Oct 2025 10:24:45 +0000
Message-ID: <454672.rc2463669998@nixpkgs.nixlore.dev>
In-Reply-To: <454672.rc2462342264@nixpkgs.nixlore.dev>
References: <454672@nixpkgs.nixlore.dev> <454672.rc2462342264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454672#discussion_r2463669998
X-GitHub-Login: backtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knobkraft-orm/package.nix b/pkgs/by-name/kn/knobkraft-orm/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "christofmuc";
> +    repo = "knobkraft-orm";
> +    rev = version;
> +    leaveDotGit = true;
> +    deepClone = true;
> +    fetchSubmodules = true;

Unfortunately, I did not know that the hashes become non-deterministic by leaving the .git directory intact during CI/CD. Locally, it all just builds fine for me (in my nixpkgs fork with `nix-build -A knobkraft-orm` and in the original source code + added nix build script with `nix-build shell.nix`).  I contacted the maintainer to raise the issue. I hope we can remove the git and the .git directory dependency.
