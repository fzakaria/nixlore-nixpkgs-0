From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Fri, 11 Sep 2026 05:06:23 +0000
Message-ID: <553381.rc3986089552@nixpkgs.nixlore.dev>
In-Reply-To: <553381.rc3981426253@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.rc3981426253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3986089552
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  # kirocrew discovers kiro-cli via PATH search, so propagatedBuildInputs
> +  # is sufficient (no need for explicit KIROCREW_KIRO_BIN environment variable).
> +  propagatedBuildInputs = lib.optional stdenv.hostPlatform.isLinux kiro-cli-unwrapped;
> +
> +  # The wheel ships no usable test suite, so nothing but the version check runs
> +  # here. doCheck has to stay true regardless: buildPythonPackage derives
> +  # doInstallCheck from it, and versionCheckHook only runs in that phase.
> +  doCheck = true;

Did you intend to mark `doCheck = true` (beyond the comment lines) removed too? I checked Nix docs and the default is `false`...
