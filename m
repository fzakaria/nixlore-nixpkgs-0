From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: Add tests.withChecks passthru to run tests
Date: Fri, 19 Sep 2025 15:09:59 +0000
Message-ID: <435033.rc2363239311@nixpkgs.nixlore.dev>
In-Reply-To: <435033.patch.305c5f1f12a8@nixpkgs.nixlore.dev>
References: <435033@nixpkgs.nixlore.dev> <435033.patch.305c5f1f12a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435033#discussion_r2363239311
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/fail-tests.patch b/pkgs/shells/bash/fail-tests.patch
> @@ -0,0 +1,27 @@
> [...]
> ++			failed=$(( failed + 1 )) || true
> ++		fi
> ++		rm -f ${BASH_TSTOUT} ;;
> + 	esac
> + done
> + 
> +-exit 0
> ++exit "$failed"

I think this is a bit fragile; while unlikely, if the number of failures is divisible by 256, this will actually `exit 0`. Additionally, there might be some exit code handling upstream from this which may handle some exit codes as acceptable. I propose a less elegant but more robust

```suggestion
+if [[ "$failed" != 0 ]]; then exit 1; fi
```
