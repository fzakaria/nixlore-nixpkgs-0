From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: Add tests.withChecks passthru to run tests
Date: Wed, 20 Aug 2025 07:53:10 +0000
Message-ID: <435033.rc2287311509@nixpkgs.nixlore.dev>
In-Reply-To: <435033.patch.305c5f1f12a8@nixpkgs.nixlore.dev>
References: <435033@nixpkgs.nixlore.dev> <435033.patch.305c5f1f12a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435033#discussion_r2287311509
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/fail-tests.patch b/pkgs/shells/bash/fail-tests.patch
> @@ -0,0 +1,19 @@
> [...]
> + 	$0|run-minimal|run-gprof)	;;
> + 	*.orig|*~) ;;
> +-	*)	echo $x ; sh $x ; rm -f ${BASH_TSTOUT} ;;
> ++	*)
> ++    echo $x
> ++    if ! sh $x; then
> ++      echo "Test $x failed"
> ++      #exit 1

Uncomment this before merging
