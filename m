From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix darwin env regression by disabling singleBinary
Date: Thu, 08 Jan 2026 13:34:50 +0000
Message-ID: <457703.rc2672384699@nixpkgs.nixlore.dev>
In-Reply-To: <457703.rc2666594501@nixpkgs.nixlore.dev>
References: <457703@nixpkgs.nixlore.dev> <457703.rc2666594501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457703#discussion_r2672384699
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
> @@ -34,6 +34,7 @@
>  
>  assert aclSupport -> acl != null;
>  assert selinuxSupport -> libselinux != null && libsepol != null;
> +assert stdenv.hostPlatform.isDarwin -> singleBinary == false; # https://debbugs.gnu.org/cgi/bugreport.cgi?bug=79714

>  I still think that the behaviour here is essentially “as expected”, AIUI matches Homebrew’s and MacPorts’ coreutils packaging

It does not. Neither Homebrew nor MacPorts enables single binary (nor pkgsrc, which makes every Darwin packager I’m aware of except us), and so do not have this bug on v9.9 (note I only empirically tested Nixpkgs & Homebrew, the others simply reviewed packaging defs). Setting `--enable-single-binary` and rebuilding with Homebrew causes the bug to occur.

> passed --disable-nls due to old limitations of the SDK packaging.

Explicit `--disable-nls` seems to no longer be needed, removing it results in coreutils configure seeming to figure on its own that it should not use it.

Nevertheless, Homebrew *does* build with NLS implicitly enabled and still has the bug with single binary enabled, so NLS seems unrelated to this bug (i.e., CoreFoundation is still linked with NLS enabled).

> I think a more proper upstream fix here would be to make env(1) detect when __CF_USER_TEXT_ENCODING wasn’t set in its initial environment and isn’t being explicitly set by the invocation, and to avoid setting it in that case. Or just handle it for env -i specifically

This is unfortunately not possible due to the nature of the bug. The issue is not with `env -i` (which works fine), it is that `env` gets the env var added to its environment before `main()` even gets invoked, which means that it’s impossible to tell if the env var is present because it was in the calling environment or if it was added by CoreFoundation. See also the original bug report and the sample program upstream showed.
