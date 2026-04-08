From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensmtpd: patch another usage of PATH_LIBEXEC
Date: Wed, 08 Apr 2026 17:33:57 +0000
Message-ID: <503259.rc3053095626@nixpkgs.nixlore.dev>
In-Reply-To: <503259.patch.bddb3008a552@nixpkgs.nixlore.dev>
References: <503259@nixpkgs.nixlore.dev> <503259.patch.bddb3008a552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503259#discussion_r3053095626
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd/proc_path.diff b/pkgs/by-name/op/opensmtpd/proc_path.diff
> @@ -24,20 +24,41 @@ index e049f07c..a1bd03a0 100644
> [...]
> + 	if (command[0] == '/')
> + 		execr = snprintf(exec, sizeof(exec), "exec %s", command);
> + 	else
> ++		proc_path = getenv("OPENSMTPD_PROC_PATH");
> ++		if (proc_path == NULL) {
> ++			proc_path = PATH_LIBEXEC;
> ++		}
> + 		execr = snprintf(exec, sizeof(exec), "exec %s/%s",

I see how indentation can be misleading here, but it's not significant in C.

Meaning, that "else" clause just covers the next statement. It originally made the second snprintf conditional , running only on absolute paths. But now it only covers reading the env var.

In only noticed cause it crashes my opensmtpd on startup with the rather obscure error `rspamd: sh: -c: line 1: syntax error near unexpected token `('`.

rspamd and the filter seem to be fine, i can execute the wrapper directly. The culprit seems to be a garbage execr coming out of the patch above. Should fail (almost ;)) deterministically with absolute paths.
