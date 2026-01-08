From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix darwin env regression by disabling singleBinary
Date: Thu, 08 Jan 2026 05:30:46 +0000
Message-ID: <457703.rc2670920704@nixpkgs.nixlore.dev>
In-Reply-To: <457703.rc2666594501@nixpkgs.nixlore.dev>
References: <457703@nixpkgs.nixlore.dev> <457703.rc2666594501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457703#discussion_r2670920704
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
> @@ -34,6 +34,7 @@
>  
>  assert aclSupport -> acl != null;
>  assert selinuxSupport -> libselinux != null && libsepol != null;
> +assert stdenv.hostPlatform.isDarwin -> singleBinary == false; # https://debbugs.gnu.org/cgi/bugreport.cgi?bug=79714

To elaborate on my last comment, I still think that the behaviour here is essentially “as expected”, AIUI matches Homebrew’s and MacPorts’ coreutils packaging, and the only reason we weren’t always getting is because we passed `--disable-nls` due to old limitations of the SDK packaging. As upstream said, we can’t really rely on avoiding CoreFoundation or locale functions in every utility, and `--disable-nls` is unnecessarily disabling functionality that we’d probably like to have.

I’d rather not add special cases for Darwin here and lock us in to not using `singleBinary` and disabling locale support because of historical Nixpkgs limitations. I think a more proper upstream fix here would be to make `env(1)` detect when `__CF_USER_TEXT_ENCODING` wasn’t set in its initial environment and isn’t being explicitly set by the invocation, and to avoid setting it in that case. (Or just handle it for `env -i` specifically; avoiding it getting set in the environment in general seems somewhat hopeless.)
