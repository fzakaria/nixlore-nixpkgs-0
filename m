From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-dkimsign: fix libexec path inconsistency
Date: Fri, 02 Jan 2026 13:47:40 +0000
Message-ID: <476203.rc2657745857@nixpkgs.nixlore.dev>
In-Reply-To: <476203.rc2657694672@nixpkgs.nixlore.dev>
References: <476203@nixpkgs.nixlore.dev> <476203.rc2657694672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476203#discussion_r2657745857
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

And of course tables work as-is, but you need to remember these executables:

```
$ nix build nixpkgs#opensmtpd

$ ls -al result
lrwxrwxrwx 1 code-server code-server 61 Jan  2 21:44 result -> /nix/store/vz364vsn4jafcllbl7dkwbc4qv7sk28q-opensmtpd-7.8.0p0

$ ls -al result/libexec/opensmtpd
total 460
dr-xr-xr-x 2 root root  4096 Jan  1  1970 .
dr-xr-xr-x 3 root root  4096 Jan  1  1970 ..
-r-xr-xr-x 1 root root 61368 Jan  1  1970 encrypt
-r-xr-xr-x 1 root root 61616 Jan  1  1970 lockspool
-r-xr-xr-x 1 root root 65784 Jan  1  1970 mail.lmtp
-r-xr-xr-x 1 root root 71160 Jan  1  1970 mail.local
-r-xr-xr-x 1 root root 70128 Jan  1  1970 mail.maildir
-r-xr-xr-x 1 root root 57440 Jan  1  1970 mail.mboxfile
-r-xr-xr-x 1 root root 57048 Jan  1  1970 mail.mda
```
