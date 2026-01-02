From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-dkimsign: fix libexec path inconsistency
Date: Fri, 02 Jan 2026 13:36:28 +0000
Message-ID: <476203.rc2657729953@nixpkgs.nixlore.dev>
In-Reply-To: <476203.rc2657694672@nixpkgs.nixlore.dev>
References: <476203@nixpkgs.nixlore.dev> <476203.rc2657694672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476203#discussion_r2657729953
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd/libexec_path.diff b/pkgs/by-name/op/opensmtpd/libexec_path.diff
> @@ -0,0 +1,12 @@
> [...]
> +index 2c78868c..4b29744d 100644
> +--- a/configure.ac
> ++++ b/configure.ac
> +@@ -70,6 +70,7 @@ AS_CASE(["$host"],
> + 			supported by bsd-setproctitle.c])
> + ],
> + 	[*-*-linux* | *-gnu* | *-k*bsd*-gnu*], [
> ++		pkglibexecdir="$libexecdir/smtpd"

You can look at my issue and [original build configure file](https://github.com/OpenSMTPD/OpenSMTPD/blob/6b362d305179cc9f5dba3eed266e7c757795365f/configure.ac#L58-L95). `pkglibexecdir` defaults to `libexec/opensmtpd`, then does things depends on OS, it only changes to `libexec/smtpd` in openbsd branch.
