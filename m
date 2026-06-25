From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: fix tests
Date: Thu, 25 Jun 2026 10:31:47 +0000
Message-ID: <534656.rc3473686441@nixpkgs.nixlore.dev>
In-Reply-To: <534656.patch.cc8706d30155@nixpkgs.nixlore.dev>
References: <534656@nixpkgs.nixlore.dev> <534656.patch.cc8706d30155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534656#discussion_r3473686441
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -221,60 +228,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>        preCheck = ''
> -        # Replace hard-coded dependencies on /bin
> -        sed -i 's|/bin/date|${lib.getExe' coreutils "date"}|' testsuite/date/date-works-1
> -
> -        # wget tests rely on network access, use simple-http-server instead
> -        simple-http-server --index &
> -        sed -i 's|http://www.google.com|http://127.0.0.1:8000|' testsuite/wget/*

Diff is a bit annoying to read since this just moves around in the same commit other stuff is changed.
