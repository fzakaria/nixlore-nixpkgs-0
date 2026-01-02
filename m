From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-dkimsign: fix libexec path inconsistency
Date: Fri, 02 Jan 2026 13:11:13 +0000
Message-ID: <476203.rc2657694672@nixpkgs.nixlore.dev>
In-Reply-To: <476203@nixpkgs.nixlore.dev>
References: <476203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476203#discussion_r2657694672
X-GitHub-Login: pks-t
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

But I don't quite understand the need for this one. OpenSMTPD already expects this to be the location for executables to be in `/smtpd`, so why is this patch required? Other filters work as-is, too. Maybe I'm missing something?
