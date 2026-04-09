From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensmtpd: patch another usage of PATH_LIBEXEC
Date: Thu, 09 Apr 2026 09:40:23 +0000
Message-ID: <503259.rc3056871142@nixpkgs.nixlore.dev>
In-Reply-To: <503259.rc3053095626@nixpkgs.nixlore.dev>
References: <503259@nixpkgs.nixlore.dev> <503259.rc3053095626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503259#discussion_r3056871142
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

No worries, happens. I just don't really get how you could have "Tested the patch with an overlay on my server, it works good" and missed this? Any explanation for that?
